const functions = require("firebase-functions");
const admin = require("firebase-admin");
const { Buffer } = require("buffer");

admin.initializeApp();
const db = admin.firestore();
const bucket = admin.storage().bucket();

exports.uploadFileFromJetAdmin = functions.firestore
  .document("products/{docId}") // JetAdmin qo‘shayotgan collection nomini yozing
  .onCreate(async (snap, context) => {
    const data = snap.data();

    if (!data.file || !data.fileName) {
      console.log("⚠️ Fayl topilmadi");
      return null;
    }

    // Faylni base64 dan bufferga o‘tkazamiz
    const buffer = Buffer.from(data.file, "base64");
    const file = bucket.file(`uploads/${data.fileName}`);

    // Storage’ga yuklash
    await file.save(buffer, {
      metadata: { contentType: data.contentType || "image/png" },
    });

    // Public URL olish
    await file.makePublic();
    const publicUrl = `https://storage.googleapis.com/${bucket.name}/uploads/${data.fileName}`;

    // Firestore hujjatini yangilash
    await snap.ref.update({
      fileUrl: publicUrl,
      uploadedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    console.log("✅ Fayl Storage’ga yuklandi:", publicUrl);
    return null;
  });
