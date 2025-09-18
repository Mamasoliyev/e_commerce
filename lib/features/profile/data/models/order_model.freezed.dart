// // GENERATED CODE - DO NOT MODIFY BY HAND
// // coverage:ignore-file
// // ignore_for_file: type=lint
// // ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

// part of 'order_model.dart';

// // **************************************************************************
// // FreezedGenerator
// // **************************************************************************

// // dart format off
// T _$identity<T>(T value) => value;

// /// @nodoc
// mixin _$OrderItemModel {

//  String get productId; String get name; double get price; int get qty; String? get variant;
// /// Create a copy of OrderItemModel
// /// with the given fields replaced by the non-null parameter values.
// @JsonKey(includeFromJson: false, includeToJson: false)
// @pragma('vm:prefer-inline')
// $OrderItemModelCopyWith<OrderItemModel> get copyWith => _$OrderItemModelCopyWithImpl<OrderItemModel>(this as OrderItemModel, _$identity);

//   /// Serializes this OrderItemModel to a JSON map.
//   Map<String, dynamic> toJson();


// @override
// bool operator ==(Object other) {
//   return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemModel&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.variant, variant) || other.variant == variant));
// }

// @JsonKey(includeFromJson: false, includeToJson: false)
// @override
// int get hashCode => Object.hash(runtimeType,productId,name,price,qty,variant);

// @override
// String toString() {
//   return 'OrderItemModel(productId: $productId, name: $name, price: $price, qty: $qty, variant: $variant)';
// }


// }

// /// @nodoc
// abstract mixin class $OrderItemModelCopyWith<$Res>  {
//   factory $OrderItemModelCopyWith(OrderItemModel value, $Res Function(OrderItemModel) _then) = _$OrderItemModelCopyWithImpl;
// @useResult
// $Res call({
//  String productId, String name, double price, int qty, String? variant
// });




// }
// /// @nodoc
// class _$OrderItemModelCopyWithImpl<$Res>
//     implements $OrderItemModelCopyWith<$Res> {
//   _$OrderItemModelCopyWithImpl(this._self, this._then);

//   final OrderItemModel _self;
//   final $Res Function(OrderItemModel) _then;

// /// Create a copy of OrderItemModel
// /// with the given fields replaced by the non-null parameter values.
// @pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? name = null,Object? price = null,Object? qty = null,Object? variant = freezed,}) {
//   return _then(_self.copyWith(
// productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
// as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
// as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
// as double,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
// as int,variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
// as String?,
//   ));
// }

// }


// /// Adds pattern-matching-related methods to [OrderItemModel].
// extension OrderItemModelPatterns on OrderItemModel {
// /// A variant of `map` that fallback to returning `orElse`.
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case final Subclass value:
// ///     return ...;
// ///   case _:
// ///     return orElse();
// /// }
// /// ```

// @optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemModel value)?  $default,{required TResult orElse(),}){
// final _that = this;
// switch (_that) {
// case _OrderItemModel() when $default != null:
// return $default(_that);case _:
//   return orElse();

// }
// }
// /// A `switch`-like method, using callbacks.
// ///
// /// Callbacks receives the raw object, upcasted.
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case final Subclass value:
// ///     return ...;
// ///   case final Subclass2 value:
// ///     return ...;
// /// }
// /// ```

// @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemModel value)  $default,){
// final _that = this;
// switch (_that) {
// case _OrderItemModel():
// return $default(_that);case _:
//   throw StateError('Unexpected subclass');

// }
// }
// /// A variant of `map` that fallback to returning `null`.
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case final Subclass value:
// ///     return ...;
// ///   case _:
// ///     return null;
// /// }
// /// ```

// @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemModel value)?  $default,){
// final _that = this;
// switch (_that) {
// case _OrderItemModel() when $default != null:
// return $default(_that);case _:
//   return null;

// }
// }
// /// A variant of `when` that fallback to an `orElse` callback.
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case Subclass(:final field):
// ///     return ...;
// ///   case _:
// ///     return orElse();
// /// }
// /// ```

// @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String name,  double price,  int qty,  String? variant)?  $default,{required TResult orElse(),}) {final _that = this;
// switch (_that) {
// case _OrderItemModel() when $default != null:
// return $default(_that.productId,_that.name,_that.price,_that.qty,_that.variant);case _:
//   return orElse();

// }
// }
// /// A `switch`-like method, using callbacks.
// ///
// /// As opposed to `map`, this offers destructuring.
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case Subclass(:final field):
// ///     return ...;
// ///   case Subclass2(:final field2):
// ///     return ...;
// /// }
// /// ```

// @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String name,  double price,  int qty,  String? variant)  $default,) {final _that = this;
// switch (_that) {
// case _OrderItemModel():
// return $default(_that.productId,_that.name,_that.price,_that.qty,_that.variant);case _:
//   throw StateError('Unexpected subclass');

// }
// }
// /// A variant of `when` that fallback to returning `null`
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case Subclass(:final field):
// ///     return ...;
// ///   case _:
// ///     return null;
// /// }
// /// ```

// @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String name,  double price,  int qty,  String? variant)?  $default,) {final _that = this;
// switch (_that) {
// case _OrderItemModel() when $default != null:
// return $default(_that.productId,_that.name,_that.price,_that.qty,_that.variant);case _:
//   return null;

// }
// }

// }

// /// @nodoc
// @JsonSerializable()

// class _OrderItemModel implements OrderItemModel {
//   const _OrderItemModel({required this.productId, required this.name, required this.price, required this.qty, this.variant});
//   factory _OrderItemModel.fromJson(Map<String, dynamic> json) => _$OrderItemModelFromJson(json);

// @override final  String productId;
// @override final  String name;
// @override final  double price;
// @override final  int qty;
// @override final  String? variant;

// /// Create a copy of OrderItemModel
// /// with the given fields replaced by the non-null parameter values.
// @override @JsonKey(includeFromJson: false, includeToJson: false)
// @pragma('vm:prefer-inline')
// _$OrderItemModelCopyWith<_OrderItemModel> get copyWith => __$OrderItemModelCopyWithImpl<_OrderItemModel>(this, _$identity);

// @override
// Map<String, dynamic> toJson() {
//   return _$OrderItemModelToJson(this, );
// }

// @override
// bool operator ==(Object other) {
//   return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemModel&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.variant, variant) || other.variant == variant));
// }

// @JsonKey(includeFromJson: false, includeToJson: false)
// @override
// int get hashCode => Object.hash(runtimeType,productId,name,price,qty,variant);

// @override
// String toString() {
//   return 'OrderItemModel(productId: $productId, name: $name, price: $price, qty: $qty, variant: $variant)';
// }


// }

// /// @nodoc
// abstract mixin class _$OrderItemModelCopyWith<$Res> implements $OrderItemModelCopyWith<$Res> {
//   factory _$OrderItemModelCopyWith(_OrderItemModel value, $Res Function(_OrderItemModel) _then) = __$OrderItemModelCopyWithImpl;
// @override @useResult
// $Res call({
//  String productId, String name, double price, int qty, String? variant
// });




// }
// /// @nodoc
// class __$OrderItemModelCopyWithImpl<$Res>
//     implements _$OrderItemModelCopyWith<$Res> {
//   __$OrderItemModelCopyWithImpl(this._self, this._then);

//   final _OrderItemModel _self;
//   final $Res Function(_OrderItemModel) _then;

// /// Create a copy of OrderItemModel
// /// with the given fields replaced by the non-null parameter values.
// @override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? name = null,Object? price = null,Object? qty = null,Object? variant = freezed,}) {
//   return _then(_OrderItemModel(
// productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
// as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
// as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
// as double,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
// as int,variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
// as String?,
//   ));
// }


// }

// /// @nodoc
// mixin _$OrderModel {

//  String get orderId; List<OrderItemModel> get items; double get totalPrice; String get status; Map<String, dynamic> get shippingAddress; DateTime get createdAt; DateTime get updatedAt;
// /// Create a copy of OrderModel
// /// with the given fields replaced by the non-null parameter values.
// @JsonKey(includeFromJson: false, includeToJson: false)
// @pragma('vm:prefer-inline')
// $OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);



// @override
// bool operator ==(Object other) {
//   return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.orderId, orderId) || other.orderId == orderId)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.shippingAddress, shippingAddress)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
// }


// @override
// int get hashCode => Object.hash(runtimeType,orderId,const DeepCollectionEquality().hash(items),totalPrice,status,const DeepCollectionEquality().hash(shippingAddress),createdAt,updatedAt);

// @override
// String toString() {
//   return 'OrderModel(orderId: $orderId, items: $items, totalPrice: $totalPrice, status: $status, shippingAddress: $shippingAddress, createdAt: $createdAt, updatedAt: $updatedAt)';
// }


// }

// /// @nodoc
// abstract mixin class $OrderModelCopyWith<$Res>  {
//   factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
// @useResult
// $Res call({
//  String orderId, List<OrderItemModel> items, double totalPrice, String status, Map<String, dynamic> shippingAddress, DateTime createdAt, DateTime updatedAt
// });




// }
// /// @nodoc
// class _$OrderModelCopyWithImpl<$Res>
//     implements $OrderModelCopyWith<$Res> {
//   _$OrderModelCopyWithImpl(this._self, this._then);

//   final OrderModel _self;
//   final $Res Function(OrderModel) _then;

// /// Create a copy of OrderModel
// /// with the given fields replaced by the non-null parameter values.
// @pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? items = null,Object? totalPrice = null,Object? status = null,Object? shippingAddress = null,Object? createdAt = null,Object? updatedAt = null,}) {
//   return _then(_self.copyWith(
// orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
// as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
// as List<OrderItemModel>,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
// as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
// as String,shippingAddress: null == shippingAddress ? _self.shippingAddress : shippingAddress // ignore: cast_nullable_to_non_nullable
// as Map<String, dynamic>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
// as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
// as DateTime,
//   ));
// }

// }


// /// Adds pattern-matching-related methods to [OrderModel].
// extension OrderModelPatterns on OrderModel {
// /// A variant of `map` that fallback to returning `orElse`.
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case final Subclass value:
// ///     return ...;
// ///   case _:
// ///     return orElse();
// /// }
// /// ```

// @optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
// final _that = this;
// switch (_that) {
// case _OrderModel() when $default != null:
// return $default(_that);case _:
//   return orElse();

// }
// }
// /// A `switch`-like method, using callbacks.
// ///
// /// Callbacks receives the raw object, upcasted.
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case final Subclass value:
// ///     return ...;
// ///   case final Subclass2 value:
// ///     return ...;
// /// }
// /// ```

// @optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
// final _that = this;
// switch (_that) {
// case _OrderModel():
// return $default(_that);case _:
//   throw StateError('Unexpected subclass');

// }
// }
// /// A variant of `map` that fallback to returning `null`.
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case final Subclass value:
// ///     return ...;
// ///   case _:
// ///     return null;
// /// }
// /// ```

// @optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
// final _that = this;
// switch (_that) {
// case _OrderModel() when $default != null:
// return $default(_that);case _:
//   return null;

// }
// }
// /// A variant of `when` that fallback to an `orElse` callback.
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case Subclass(:final field):
// ///     return ...;
// ///   case _:
// ///     return orElse();
// /// }
// /// ```

// @optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  List<OrderItemModel> items,  double totalPrice,  String status,  Map<String, dynamic> shippingAddress,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
// switch (_that) {
// case _OrderModel() when $default != null:
// return $default(_that.orderId,_that.items,_that.totalPrice,_that.status,_that.shippingAddress,_that.createdAt,_that.updatedAt);case _:
//   return orElse();

// }
// }
// /// A `switch`-like method, using callbacks.
// ///
// /// As opposed to `map`, this offers destructuring.
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case Subclass(:final field):
// ///     return ...;
// ///   case Subclass2(:final field2):
// ///     return ...;
// /// }
// /// ```

// @optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  List<OrderItemModel> items,  double totalPrice,  String status,  Map<String, dynamic> shippingAddress,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
// switch (_that) {
// case _OrderModel():
// return $default(_that.orderId,_that.items,_that.totalPrice,_that.status,_that.shippingAddress,_that.createdAt,_that.updatedAt);case _:
//   throw StateError('Unexpected subclass');

// }
// }
// /// A variant of `when` that fallback to returning `null`
// ///
// /// It is equivalent to doing:
// /// ```dart
// /// switch (sealedClass) {
// ///   case Subclass(:final field):
// ///     return ...;
// ///   case _:
// ///     return null;
// /// }
// /// ```

// @optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  List<OrderItemModel> items,  double totalPrice,  String status,  Map<String, dynamic> shippingAddress,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
// switch (_that) {
// case _OrderModel() when $default != null:
// return $default(_that.orderId,_that.items,_that.totalPrice,_that.status,_that.shippingAddress,_that.createdAt,_that.updatedAt);case _:
//   return null;

// }
// }

// }

// /// @nodoc


// class _OrderModel implements OrderModel {
//   const _OrderModel({required this.orderId, required final  List<OrderItemModel> items, required this.totalPrice, required this.status, required final  Map<String, dynamic> shippingAddress, required this.createdAt, required this.updatedAt}): _items = items,_shippingAddress = shippingAddress;
  

// @override final  String orderId;
//  final  List<OrderItemModel> _items;
// @override List<OrderItemModel> get items {
//   if (_items is EqualUnmodifiableListView) return _items;
//   // ignore: implicit_dynamic_type
//   return EqualUnmodifiableListView(_items);
// }

// @override final  double totalPrice;
// @override final  String status;
//  final  Map<String, dynamic> _shippingAddress;
// @override Map<String, dynamic> get shippingAddress {
//   if (_shippingAddress is EqualUnmodifiableMapView) return _shippingAddress;
//   // ignore: implicit_dynamic_type
//   return EqualUnmodifiableMapView(_shippingAddress);
// }

// @override final  DateTime createdAt;
// @override final  DateTime updatedAt;

// /// Create a copy of OrderModel
// /// with the given fields replaced by the non-null parameter values.
// @override @JsonKey(includeFromJson: false, includeToJson: false)
// @pragma('vm:prefer-inline')
// _$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);



// @override
// bool operator ==(Object other) {
//   return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.orderId, orderId) || other.orderId == orderId)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._shippingAddress, _shippingAddress)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
// }


// @override
// int get hashCode => Object.hash(runtimeType,orderId,const DeepCollectionEquality().hash(_items),totalPrice,status,const DeepCollectionEquality().hash(_shippingAddress),createdAt,updatedAt);

// @override
// String toString() {
//   return 'OrderModel(orderId: $orderId, items: $items, totalPrice: $totalPrice, status: $status, shippingAddress: $shippingAddress, createdAt: $createdAt, updatedAt: $updatedAt)';
// }


// }

// /// @nodoc
// abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
//   factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
// @override @useResult
// $Res call({
//  String orderId, List<OrderItemModel> items, double totalPrice, String status, Map<String, dynamic> shippingAddress, DateTime createdAt, DateTime updatedAt
// });




// }
// /// @nodoc
// class __$OrderModelCopyWithImpl<$Res>
//     implements _$OrderModelCopyWith<$Res> {
//   __$OrderModelCopyWithImpl(this._self, this._then);

//   final _OrderModel _self;
//   final $Res Function(_OrderModel) _then;

// /// Create a copy of OrderModel
// /// with the given fields replaced by the non-null parameter values.
// @override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? items = null,Object? totalPrice = null,Object? status = null,Object? shippingAddress = null,Object? createdAt = null,Object? updatedAt = null,}) {
//   return _then(_OrderModel(
// orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
// as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
// as List<OrderItemModel>,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
// as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
// as String,shippingAddress: null == shippingAddress ? _self._shippingAddress : shippingAddress // ignore: cast_nullable_to_non_nullable
// as Map<String, dynamic>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
// as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
// as DateTime,
//   ));
// }


// }

// // dart format on
