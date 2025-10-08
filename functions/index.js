/**
 * Firebase Cloud Functions - E-commerce Notifications
 */

const {
    onDocumentCreated,
    onDocumentUpdated,
} = require("firebase-functions/v2/firestore");
const { initializeApp } = require("firebase-admin/app");
const { getFirestore } = require("firebase-admin/firestore");
const { getMessaging } = require("firebase-admin/messaging");

initializeApp();
const db = getFirestore();
const messaging = getMessaging();

/**
 * Helper: Send Notification
 */
async function sendNotification(token, notification, data = {}) {
    const message = {
        token,
        notification,
        data,
        android: { priority: "high" },
        apns: { payload: { aps: { sound: "default" } } },
    };
    try {
        await messaging.send(message);
        console.log("✅ Notification yuborildi:", notification.title);
    } catch (e) {
        console.error("❌ Xato:", e);
    }
}

/**
 * 1. Yangi Buyurtma (Global Orders)
 */
exports.sendNewOrderNotification = onDocumentCreated(
    "orders/{orderId}",
    async (event) => {
        const orderData = event.data.data();
        const orderId = event.params.orderId;

        const userDoc = await db.doc(`users/${orderData.userId}`).get();
        if (!userDoc.exists || !userDoc.data().fcmToken) {
            console.log("⚠️ Token topilmadi");
            return;
        }

        const token = userDoc.data().fcmToken;
        await sendNotification(token, {
            title: "Buyurtmangiz Qabul Qilindi! 🛒",
            body: `Raqam: #${orderId} | Umumiy: ${orderData.totalPrice} so'm`,
        }, {
            type: "order_confirmation",
            orderId,
        });
    }
);

/**
 * 2. Abandoned Cart (3 kundan keyin)
 */
exports.sendAbandonedCartReminder = onDocumentUpdated(
    "carts/{cartId}",
    async (event) => {
        const after = event.data.after.data();
        if (!after) return;

        const addedAt = after.addedAt?.toDate
            ? after.addedAt.toDate()
            : new Date(after.addedAt);

        const now = new Date();
        const diffInDays = (now - addedAt) / (1000 * 60 * 60 * 24);

        if (diffInDays >= 3 && after.items?.length > 0) {
            const userDoc = await db.doc(`users/${after.userId}`).get();
            if (!userDoc.exists || !userDoc.data().fcmToken) {
                console.log("⚠️ Token topilmadi");
                return;
            }

            const token = userDoc.data().fcmToken;
            await sendNotification(token, {
                title: "Savatingizni unutdingizmi? 📦",
                body: `Savatchangizda ${after.items.length} ta mahsulot bor.`,
            }, {
                type: "abandoned_cart",
                cartId: event.params.cartId,
            });
        }
    }
);

/**
 * 3. Yangi Chegirma (Banner)
 */
exports.sendNewSaleNotification = onDocumentCreated(
    "banners/{bannerId}",
    async (event) => {
        const banner = event.data.data();
        if (!banner.isActive) return;

        const message = {
            topic: "sales", // Barcha obuna bo‘lganlarga
            notification: {
                title: "Yangi Chegirma! 🔥",
                body: `${banner.title} - ${banner.description}`,
            },
            data: {
                type: "new_sale",
                bannerId: event.params.bannerId,
            },
        };

        try {
            await messaging.send(message);
            console.log("✅ Banner orqali chegirma yuborildi");
        } catch (e) {
            console.error("❌ Xato:", e);
        }
    }
);

/**
 * 4. Buyurtma Status Yangilansa
 */
exports.sendOrderStatusNotification = onDocumentUpdated(
    "orders/{orderId}",
    async (event) => {
        const before = event.data.before.data();
        const after = event.data.after.data();
        if (!before || !after) return;

        if (before.status !== after.status) {
            const userDoc = await db.doc(`users/${after.userId}`).get();
            if (!userDoc.exists || !userDoc.data().fcmToken) {
                console.log("⚠️ Token topilmadi");
                return;
            }

            const token = userDoc.data().fcmToken;
            await sendNotification(token, {
                title: "Buyurtma Holati Yangilandi 🚚",
                body: `Buyurtmangiz endi: ${after.status}`,
            }, {
                type: "order_status",
                status: after.status,
                orderId: event.params.orderId,
            });
        }
    }
);

/**
 * 5. Notification Logs saqlash
 */
exports.logNotifications = onDocumentCreated(
    "notifications/{notifId}",
    async (event) => {
        const notif = event.data.data();
        console.log("📩 Yangi notification loglandi:", notif);
    }
);
