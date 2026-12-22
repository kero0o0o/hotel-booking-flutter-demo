// Hotel Booking Demo — Arabic-first Flutter app (demo project by Kero)
// Screens: Home → Rooms → Room details → Checkout (Mada / Apple Pay / Visa) →
// Confirmation, plus "My bookings". Arabic (RTL) by default, English toggle.
// Demo only: no real payments are made.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const HotelApp());

// ---------------------------------------------------------------------------
// App + language
// ---------------------------------------------------------------------------

class HotelApp extends StatefulWidget {
  const HotelApp({super.key});

  @override
  State<HotelApp> createState() => _HotelAppState();
}

class _HotelAppState extends State<HotelApp> {
  bool arabic = true;
  final bookings = <Booking>[];

  @override
  Widget build(BuildContext context) {
    final t = T(arabic);
    return AppScope(
      t: t,
      bookings: bookings,
      toggleLanguage: () => setState(() => arabic = !arabic),
      addBooking: (b) => setState(() => bookings.insert(0, b)),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Hotel Booking Demo',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF8A5A2B),
            primary: const Color(0xFF7A4E22),
            surface: const Color(0xFFFBF8F3),
          ),
          scaffoldBackgroundColor: const Color(0xFFFBF8F3),
        ),
        locale: arabic ? const Locale('ar') : const Locale('en'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) => PhoneFrame(child: child!),
        home: const HomeScreen(),
      ),
    );
  }
}

class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.t,
    required this.bookings,
    required this.toggleLanguage,
    required this.addBooking,
    required super.child,
  });

  final T t;
  final List<Booking> bookings;
  final VoidCallback toggleLanguage;
  final ValueChanged<Booking> addBooking;

  static AppScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!;

  @override
  bool updateShouldNotify(AppScope old) => true;
}

/// All UI text in Arabic and English, plus number and date formatting.
class T {
  const T(this.ar);
  final bool ar;

  String get hotelName => ar ? 'فندق نجمة الرياض' : 'Riyadh Star Hotel';
  String get welcome => ar ? 'أهلًا بك 👋' : 'Welcome 👋';
  String get tagline =>
      ar ? 'إقامة هادئة في قلب الرياض' : 'A calm stay in the heart of Riyadh';
  String get checkIn => ar ? 'الوصول' : 'Check-in';
  String get checkOut => ar ? 'المغادرة' : 'Check-out';
  String get guests => ar ? 'الضيوف' : 'Guests';
  String get searchRooms => ar ? 'اعرض الغرف المتاحة' : 'Show available rooms';
  String get amenities => ar ? 'المرافق' : 'Amenities';
  String get availableRooms => ar ? 'الغرف المتاحة' : 'Available rooms';
  String get perNight => ar ? '/ الليلة' : '/ night';
  String get bookNow => ar ? 'احجز الآن' : 'Book now';
  String get roomDetails => ar ? 'تفاصيل الغرفة' : 'Room details';
  String get whatsIncluded => ar ? 'تشمل الإقامة' : "What's included";
  String get checkout => ar ? 'تأكيد الحجز' : 'Confirm booking';
  String get guestInfo => ar ? 'بيانات الضيف' : 'Guest details';
  String get fullName => ar ? 'الاسم الكامل' : 'Full name';
  String get phone => ar ? 'رقم الجوال' : 'Mobile number';
  String get payment => ar ? 'طريقة الدفع' : 'Payment method';
  String get summary => ar ? 'ملخص الحجز' : 'Booking summary';
  String get vat => ar ? 'ضريبة القيمة المضافة (١٥٪)' : 'VAT (15%)';
  String get total => ar ? 'الإجمالي' : 'Total';
  String get payNow => ar ? 'ادفع' : 'Pay';
  String get demoNote => ar
      ? 'نسخة تجريبية: لن يتم خصم أي مبلغ.'
      : 'Demo version: no payment will be charged.';
  String get confirmed => ar ? 'تم تأكيد حجزك!' : 'Your booking is confirmed!';
  String get bookingRef => ar ? 'رقم الحجز' : 'Booking reference';
  String get backHome => ar ? 'العودة للرئيسية' : 'Back to home';
  String get myBookings => ar ? 'حجوزاتي' : 'My bookings';
  String get noBookings => ar ? 'لا توجد حجوزات بعد' : 'No bookings yet';
  String get language => ar ? 'English' : 'العربية';
  String get enterName => ar ? 'اكتب اسمك' : 'Enter your name';
  String get enterPhone =>
      ar ? 'اكتب رقم جوال سعودي صحيح' : 'Enter a valid Saudi mobile number';

  String nights(int n) => ar ? '${d('$n')} ${n == 1 ? 'ليلة' : n == 2 ? 'ليلتان' : n <= 10 ? 'ليالٍ' : 'ليلة'}' : '$n night${n == 1 ? '' : 's'}';
  String guestsCount(int n) => ar ? '${d('$n')} ${n == 1 ? 'ضيف' : n == 2 ? 'ضيفان' : 'ضيوف'}' : '$n guest${n == 1 ? '' : 's'}';
  String sar(num v) => ar ? '${d(v.round().toString())} ر.س' : 'SAR ${v.round()}';

  String date(DateTime x) {
    const arMonths = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];
    const enMonths = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return ar ? '${d('${x.day}')} ${arMonths[x.month - 1]}' : '${enMonths[x.month - 1]} ${x.day}';
  }

  /// Western → Arabic-Indic digits when the app is in Arabic.
  String d(String s) {
    if (!ar) return s;
    const w = '0123456789', a = '٠١٢٣٤٥٦٧٨٩';
    return s.split('').map((c) {
      final i = w.indexOf(c);
      return i >= 0 ? a[i] : c;
    }).join();
  }
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class Room {
  const Room({
    required this.nameAr,
    required this.nameEn,
    required this.descAr,
    required this.descEn,
    required this.price,
    required this.size,
    required this.maxGuests,
    required this.color,
    required this.icon,
  });

  final String nameAr, nameEn, descAr, descEn;
  final int price, size, maxGuests;
  final Color color;
  final IconData icon;

  String name(T t) => t.ar ? nameAr : nameEn;
  String desc(T t) => t.ar ? descAr : descEn;
}

const rooms = [
  Room(
    nameAr: 'غرفة مفردة',
    nameEn: 'Single room',
    descAr: 'سرير مفرد مريح، مكتب عمل، وإطلالة على المدينة.',
    descEn: 'A comfy single bed, work desk and a city view.',
    price: 320,
    size: 22,
    maxGuests: 1,
    color: Color(0xFFD9C3A5),
    icon: Icons.single_bed_rounded,
  ),
  Room(
    nameAr: 'غرفة مزدوجة',
    nameEn: 'Double room',
    descAr: 'سرير كبير، ركن جلوس، ومناسبة للأزواج ورحلات العمل.',
    descEn: 'King bed and a seating corner, great for couples and business.',
    price: 450,
    size: 30,
    maxGuests: 2,
    color: Color(0xFFB9CBB8),
    icon: Icons.king_bed_rounded,
  ),
  Room(
    nameAr: 'جناح عائلي',
    nameEn: 'Family suite',
    descAr: 'غرفتا نوم، صالة واسعة، ومطبخ صغير للعائلات.',
    descEn: 'Two bedrooms, a large living room and a kitchenette.',
    price: 780,
    size: 55,
    maxGuests: 4,
    color: Color(0xFFC9B8D6),
    icon: Icons.family_restroom_rounded,
  ),
];

class Booking {
  Booking({
    required this.room,
    required this.from,
    required this.to,
    required this.guests,
    required this.total,
    required this.ref,
  });

  final Room room;
  final DateTime from, to;
  final int guests;
  final double total;
  final String ref;

  int get nights => to.difference(from).inDays;
}

// ---------------------------------------------------------------------------
// Home
// ---------------------------------------------------------------------------

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late DateTime from = _today().add(const Duration(days: 1));
  late DateTime to = from.add(const Duration(days: 2));
  int guests = 2;

  static DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  Future<void> _pickDates() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: _today(),
      lastDate: _today().add(const Duration(days: 365)),
      initialDateRange: DateTimeRange(start: from, end: to),
    );
    if (range != null && range.duration.inDays > 0) {
      setState(() {
        from = range.start;
        to = range.end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final t = scope.t;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.welcome,
                          style: TextStyle(color: scheme.outline, fontSize: 14)),
                      Text(t.hotelName,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: scope.toggleLanguage,
                  child: Text(t.language),
                ),
                IconButton.filledTonal(
                  tooltip: t.myBookings,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MyBookingsScreen()),
                  ),
                  icon: Badge(
                    isLabelVisible: scope.bookings.isNotEmpty,
                    label: Text(t.d('${scope.bookings.length}')),
                    child: const Icon(Icons.luggage_outlined),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            // Hero
            Container(
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                  colors: [Color(0xFF7A4E22), Color(0xFFC08A4E)],
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Stack(
                children: [
                  PositionedDirectional(
                    end: -10,
                    bottom: -10,
                    child: Icon(Icons.apartment_rounded,
                        size: 130, color: Colors.white.withValues(alpha: 0.18)),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          for (var i = 0; i < 4; i++)
                            const Icon(Icons.star_rounded,
                                size: 18, color: Color(0xFFFFD27A)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.tagline,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Search card
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: scheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _Field(
                            icon: Icons.login_rounded,
                            label: t.checkIn,
                            value: t.date(from),
                            onTap: _pickDates,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _Field(
                            icon: Icons.logout_rounded,
                            label: t.checkOut,
                            value: t.date(to),
                            onTap: _pickDates,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _Field(
                            icon: Icons.people_alt_outlined,
                            label: t.guests,
                            value: t.guestsCount(guests),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton.outlined(
                          onPressed: guests > 1
                              ? () => setState(() => guests--)
                              : null,
                          icon: const Icon(Icons.remove),
                        ),
                        IconButton.outlined(
                          onPressed: guests < 4
                              ? () => setState(() => guests++)
                              : null,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: FilledButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                RoomsScreen(from: from, to: to, guests: guests),
                          ),
                        ),
                        child: Text(
                          '${t.searchRooms} · ${t.nights(to.difference(from).inDays)}',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(t.amenities,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final a in _amenities(t))
                  Chip(
                    avatar: Icon(a.$1, size: 18, color: scheme.primary),
                    label: Text(a.$2),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: scheme.outlineVariant),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

List<(IconData, String)> _amenities(T t) => [
      (Icons.wifi_rounded, t.ar ? 'واي فاي مجاني' : 'Free Wi-Fi'),
      (Icons.local_parking_rounded, t.ar ? 'موقف سيارات' : 'Parking'),
      (Icons.free_breakfast_outlined, t.ar ? 'إفطار' : 'Breakfast'),
      (Icons.support_agent_rounded, t.ar ? 'استقبال ٢٤ ساعة' : '24h reception'),
      (Icons.mosque_outlined, t.ar ? 'مصلى' : 'Prayer room'),
    ];

class _Field extends StatelessWidget {
  const _Field({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label, value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(fontSize: 12, color: scheme.outline)),
                  Text(value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Rooms list
// ---------------------------------------------------------------------------

class RoomsScreen extends StatelessWidget {
  const RoomsScreen(
      {super.key, required this.from, required this.to, required this.guests});

  final DateTime from, to;
  final int guests;

  @override
  Widget build(BuildContext context) {
    final t = AppScope.of(context).t;
    final scheme = Theme.of(context).colorScheme;
    final fitting = rooms.where((r) => r.maxGuests >= guests).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(t.availableRooms),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '${t.date(from)} – ${t.date(to)} · ${t.guestsCount(guests)}',
              style: TextStyle(color: scheme.outline),
            ),
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: fitting.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, i) {
          final r = fitting[i];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    RoomScreen(room: r, from: from, to: to, guests: guests),
              ),
            ),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _RoomImage(room: r, height: 120),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.name(t),
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(r.desc(t),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: scheme.outline)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Text(t.sar(r.price),
                                style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: scheme.primary)),
                            const SizedBox(width: 4),
                            Text(t.perNight,
                                style: TextStyle(color: scheme.outline)),
                            const Spacer(),
                            Text(t.ar
                                ? '${t.d('${r.size}')} م²'
                                : '${r.size} m²'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RoomImage extends StatelessWidget {
  const _RoomImage({required this.room, required this.height});

  final Room room;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Container(
        height: height,
        width: double.infinity,
        color: room.color,
        child: Icon(room.icon, size: height * 0.5, color: Colors.white),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Room details
// ---------------------------------------------------------------------------

class RoomScreen extends StatelessWidget {
  const RoomScreen({
    super.key,
    required this.room,
    required this.from,
    required this.to,
    required this.guests,
  });

  final Room room;
  final DateTime from, to;
  final int guests;

  @override
  Widget build(BuildContext context) {
    final t = AppScope.of(context).t;
    final scheme = Theme.of(context).colorScheme;
    final nights = to.difference(from).inDays;
    final included = t.ar
        ? ['إفطار لشخصين', 'إلغاء مجاني قبل ٢٤ ساعة', 'واي فاي سريع', 'تكييف مركزي']
        : ['Breakfast for two', 'Free cancellation 24h before', 'Fast Wi-Fi', 'Central A/C'];

    return Scaffold(
      appBar: AppBar(title: Text(t.roomDetails)),
      body: ListView(
        children: [
          _RoomImage(room: room, height: 200),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(room.name(t),
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(room.desc(t),
                    style: TextStyle(color: scheme.outline, height: 1.6)),
                const SizedBox(height: 18),
                Text(t.whatsIncluded,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                for (final item in included)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            size: 20, color: scheme.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomBar(
        label: '${t.sar(room.price * nights)} · ${t.nights(nights)}',
        button: t.bookNow,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                CheckoutScreen(room: room, from: from, to: to, guests: guests),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar(
      {required this.label, required this.button, required this.onPressed});

  final String label, button;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: scheme.outlineVariant)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800)),
            ),
            FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                  minimumSize: const Size(120, 48)),
              child: Text(button),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Checkout
// ---------------------------------------------------------------------------

enum PayMethod { mada, applePay, visa }

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.room,
    required this.from,
    required this.to,
    required this.guests,
  });

  final Room room;
  final DateTime from, to;
  final int guests;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final phone = TextEditingController();
  PayMethod method = PayMethod.mada;

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final t = scope.t;
    final scheme = Theme.of(context).colorScheme;
    final nights = widget.to.difference(widget.from).inDays;
    final subtotal = (widget.room.price * nights).toDouble();
    final vat = subtotal * 0.15;
    final total = subtotal + vat;

    final methods = {
      PayMethod.mada: (t.ar ? 'مدى' : 'mada', Icons.credit_card_rounded),
      PayMethod.applePay: ('Apple Pay', Icons.phone_iphone_rounded),
      PayMethod.visa: (t.ar ? 'فيزا / ماستركارد' : 'Visa / Mastercard',
          Icons.payment_rounded),
    };

    return Scaffold(
      appBar: AppBar(title: Text(t.checkout)),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(t.guestInfo,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                labelText: t.fullName,
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.person_outline),
              ),
              validator: (v) =>
                  (v == null || v.trim().length < 3) ? t.enterName : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: phone,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                labelText: t.phone,
                hintText: '05XXXXXXXX',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.phone_outlined),
              ),
              validator: (v) =>
                  RegExp(r'^05\d{8}$').hasMatch(v?.trim() ?? '')
                      ? null
                      : t.enterPhone,
            ),
            const SizedBox(height: 22),
            Text(t.payment,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            for (final e in methods.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => setState(() => method = e.key),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        width: method == e.key ? 2 : 1,
                        color: method == e.key
                            ? scheme.primary
                            : scheme.outlineVariant,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(e.value.$2, color: scheme.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(e.value.$1,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                        ),
                        Icon(
                          method == e.key
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: method == e.key
                              ? scheme.primary
                              : scheme.outline,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                children: [
                  _Line(t.summary, '', bold: true),
                  const SizedBox(height: 8),
                  _Line('${widget.room.name(t)} · ${t.nights(nights)}',
                      t.sar(subtotal)),
                  _Line(t.vat, t.sar(vat)),
                  const Divider(height: 20),
                  _Line(t.total, t.sar(total), bold: true),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: scheme.outline),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(t.demoNote,
                      style: TextStyle(fontSize: 12, color: scheme.outline)),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: _BottomBar(
        label: t.sar(total),
        button: t.payNow,
        onPressed: () {
          if (!(formKey.currentState?.validate() ?? false)) return;
          final ref =
              'RS-${(100000 + math.Random().nextInt(899999)).toString()}';
          final booking = Booking(
            room: widget.room,
            from: widget.from,
            to: widget.to,
            guests: widget.guests,
            total: total,
            ref: ref,
          );
          scope.addBooking(booking);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (_) => ConfirmationScreen(booking: booking)),
            (r) => r.isFirst,
          );
        },
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.a, this.b, {this.bold = false});

  final String a, b;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
        fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        fontSize: bold ? 16 : 14);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(a, style: style)),
          Text(b, style: style),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Confirmation + my bookings
// ---------------------------------------------------------------------------

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key, required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final t = AppScope.of(context).t;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: scheme.primaryContainer,
                child: Icon(Icons.check_rounded,
                    size: 52, color: scheme.primary),
              ),
              const SizedBox(height: 18),
              Text(t.confirmed,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800)),
              const SizedBox(height: 18),
              _BookingCard(booking: booking),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(t.backHome),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final t = AppScope.of(context).t;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: [
          _Line(t.bookingRef, booking.ref, bold: true),
          _Line(booking.room.name(t), t.nights(booking.nights)),
          _Line('${t.date(booking.from)} – ${t.date(booking.to)}',
              t.guestsCount(booking.guests)),
          const Divider(height: 18),
          _Line(t.total, t.sar(booking.total), bold: true),
        ],
      ),
    );
  }
}

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final t = scope.t;
    return Scaffold(
      appBar: AppBar(title: Text(t.myBookings)),
      body: scope.bookings.isEmpty
          ? Center(child: Text(t.noBookings))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: scope.bookings.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _BookingCard(booking: scope.bookings[i]),
            ),
    );
  }
}

// ---------------------------------------------------------------------------
// Phone frame for wide screens (Chrome), so screenshots look like a phone
// ---------------------------------------------------------------------------

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) return child;
        final height = math.min(844.0, constraints.maxHeight - 48);
        const width = 390.0;
        final media = MediaQuery.of(context);
        return ColoredBox(
          color: const Color(0xFF2B2118),
          child: Center(
            child: Container(
              width: width + 20,
              height: height + 20,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(48),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(38),
                child: MediaQuery(
                  data: media.copyWith(
                    size: Size(width, height),
                    padding: const EdgeInsets.only(top: 12),
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
