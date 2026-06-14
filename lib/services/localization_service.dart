import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/marketplace_provider.dart';

class LocalizationService {
  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Navigation
      'Explore': 'Explore',
      'Search': 'Search',
      'Sell Car': 'Sell Car',
      'Saved': 'Saved',
      'My Garage': 'My Garage',
      'AutoSphere': 'AutoSphere',

      // General / Detail Card
      'Details': 'Details',
      'PRICE': 'PRICE',
      'Mileage': 'Mileage',
      'Transmission': 'Transmission',
      'Fuel Type': 'Fuel Type',
      'Exterior Color': 'Exterior Color',
      'Year': 'Year',
      'Engine / Motor': 'Engine / Motor',
      'Image unavailable': 'Image unavailable',
      'miles': 'miles',
      'mi': 'mi',

      // Explore Tab
      'Browse by Brand': 'Browse by Brand',
      'View All': 'View All',
      'Featured Vehicles': 'Featured Vehicles',
      'No listings available. Add a new listing!': 'No listings available. Add a new listing!',
      'Premium Dealership': 'Premium Dealership',
      'Discover the Future\nof High Performance': 'Discover the Future\nof High Performance',
      'Discover the Future\nof Performance': 'Discover the Future\nof Performance',
      'Explore premium curated listings with instant local details.': 'Explore premium curated listings with instant local details.',
      'Search for Tesla, M4, Porsche...': 'Search for Tesla, M4, Porsche...',

      // Search Tab
      'Find Vehicles': 'Find Vehicles',
      'Search brand, model, description...': 'Search brand, model, description...',
      'Showing {0} results': 'Showing {0} results',
      'Showing {0} result': 'Showing {0} result',
      'Reset Filters': 'Reset Filters',
      'No Vehicles Found': 'No Vehicles Found',
      'Try broadening your search query or loosening your filters.': 'Try broadening your search query or loosening your filters.',
      'Reset All Filters': 'Reset All Filters',
      'Apply Filters': 'Apply Filters',

      // Filters Widget
      'Filters': 'Filters',
      'Clear All': 'Clear All',
      'BRAND': 'BRAND',
      'All Brands': 'All Brands',
      'PRICE RANGE': 'PRICE RANGE',
      'YEAR RANGE': 'YEAR RANGE',
      'BODY COLOR': 'BODY COLOR',
      'Select Color': 'Select Color',
      'Select Transmission': 'Select Transmission',
      'Select Fuel Type': 'Select Fuel Type',
      'All colors': 'All colors',
      'All transmissions': 'All transmissions',
      'All fuel types': 'All fuel types',

      // Add Listing Tab
      'Sell Your Car': 'Sell Your Car',
      'Listing Information': 'Listing Information',
      'Provide detailed specifications to attract premium buyers.': 'Provide detailed specifications to attract premium buyers.',
      'Brand *': 'Brand *',
      'Please select a brand': 'Please select a brand',
      'Model *': 'Model *',
      'Please enter a model': 'Please enter a model',
      'e.g. Model Y, GT3 RS, Mustang': 'e.g. Model Y, GT3 RS, Mustang',
      'Year *': 'Year *',
      'e.g. 2024': 'e.g. 2024',
      'Enter year (1900-2026)': 'Enter year (1900-2026)',
      'Price (\$) *': 'Price (\$) *',
      'e.g. 45000': 'e.g. 45000',
      'Enter valid price': 'Enter valid price',
      'Mileage (mi) *': 'Mileage (mi) *',
      'e.g. 15000': 'e.g. 15000',
      'Enter mileage': 'Enter mileage',
      'Engine Size / Power': 'Engine Size / Power',
      'e.g. 3.0L Twin-Turbo': 'e.g. 3.0L Twin-Turbo',
      'Please specify engine specs': 'Please specify engine specs',
      'Vehicle Images': 'Vehicle Images',
      'Use premium brand photo preset (Recommended)': 'Use premium brand photo preset (Recommended)',
      'Custom Image URL': 'Custom Image URL',
      'Please enter custom image URL': 'Please enter custom image URL',
      'Detailed Description': 'Detailed Description',
      'Describe your car *': 'Describe your car *',
      'Highlight options, modifications, history, and status.': 'Highlight options, modifications, history, and status.',
      'Please enter a description': 'Please enter a description',
      'Seller Contact Details': 'Seller Contact Details',
      'Full Name': 'Full Name',
      'Phone Number': 'Phone Number',
      'Email Address': 'Email Address',
      'Publish Listing': 'Publish Listing',
      'Listing published successfully!': 'Listing published successfully!',
      'Failed to publish listing. Please try again.': 'Failed to publish listing. Please try again.',

      // Saved Tab
      'Saved Vehicles': 'Saved Vehicles',
      'No Saved Vehicles': 'No Saved Vehicles',
      'Tap the heart icon on any vehicle to add it to your saved garage list.': 'Tap the heart icon on any vehicle to add it to your saved garage list.',
      'Explore Vehicles': 'Explore Vehicles',

      // My Garage Tab
      'My Garage Listings': 'My Garage Listings',
      'Garage is Empty': 'Garage is Empty',
      'List your vehicle on AutoSphere to sell it at the best market value.': 'List your vehicle on AutoSphere to sell it at the best market value.',
      'Sell Your Car Now': 'Sell Your Car Now',
      'Delete Listing': 'Delete Listing',
      'Are you sure you want to permanently delete your listing for {0}?': 'Are you sure you want to permanently delete your listing for {0}?',
      'Cancel': 'Cancel',
      'Delete': 'Delete',
      'Listing deleted successfully.': 'Listing deleted successfully.',
      'Failed to delete listing.': 'Failed to delete listing.',

      // Detail Screen
      'Asking Price: ': 'Asking Price: ',
      'Seller Description': 'Seller Description',
      'Contact Seller': 'Contact Seller',
      'Authorized Private Seller': 'Authorized Private Seller',
      'Call': 'Call',
      'Email': 'Email',
      'Make Offer': 'Make Offer',
      'Close': 'Close',
      'Your Offer (\$)': 'Your Offer (\$)',
      'Send Offer': 'Send Offer',
      'Your offer of {0} has been sent to {1}!': 'Your offer of {0} has been sent to {1}!',
      'In a real app, this would open the native device client for phone/email.': 'In a real app, this would open the native device client for phone/email.',

      // Picker UI
      'Language': 'Language',
      'Select Language': 'Select Language',
      'English': 'English',
      'Arabic': 'Arabic',
      'Kurdish (Sorani)': 'Kurdish (Sorani)',

      // Brands
      'Tesla': 'Tesla',
      'Porsche': 'Porsche',
      'BMW': 'BMW',
      'Mercedes-Benz': 'Mercedes-Benz',
      'Audi': 'Audi',
      'Toyota': 'Toyota',
      'Ford': 'Ford',
      'Chevrolet': 'Chevrolet',
      'Honda': 'Honda',
      'Nissan': 'Nissan',
      'Lexus': 'Lexus',
      'Land Rover': 'Land Rover',

      // Colors
      'White': 'White',
      'Black': 'Black',
      'Slate Gray': 'Slate Gray',
      'Metallic Silver': 'Metallic Silver',
      'Crimson Red': 'Crimson Red',
      'Deep Blue': 'Deep Blue',
      'British Racing Green': 'British Racing Green',
      'Yellow Gold': 'Yellow Gold',
      'Bronze': 'Bronze',
      'Orange': 'Orange',

      // Transmissions
      'Automatic': 'Automatic',
      'Manual': 'Manual',
      'Dual-Clutch (DCT)': 'Dual-Clutch (DCT)',
      'CVT': 'CVT',

      // Fuel Types
      'Petrol': 'Petrol',
      'Diesel': 'Diesel',
      'Electric': 'Electric',
      'Hybrid': 'Hybrid',
      'Plug-in Hybrid': 'Plug-in Hybrid',
    },
    'ar': {
      // Navigation
      'Explore': 'استكشاف',
      'Search': 'بحث',
      'Sell Car': 'بيع سيارة',
      'Saved': 'المحفوظة',
      'My Garage': 'مرأبي',
      'AutoSphere': 'أوتو سفير',

      // General / Detail Card
      'Details': 'التفاصيل',
      'PRICE': 'السعر',
      'Mileage': 'المسافة المقطوعة',
      'Transmission': 'ناقل الحركة',
      'Fuel Type': 'نوع الوقود',
      'Exterior Color': 'اللون الخارجي',
      'Year': 'السنة',
      'Engine / Motor': 'المحرك',
      'Image unavailable': 'الصورة غير متاحة',
      'miles': 'ميل',
      'mi': 'ميل',

      // Explore Tab
      'Browse by Brand': 'تصفح حسب الماركة',
      'View All': 'عرض الكل',
      'Featured Vehicles': 'السيارات المميزة',
      'No listings available. Add a new listing!': 'لا توجد قوائم متاحة. أضف قائمة جديدة!',
      'Premium Dealership': 'معرض سيارات مميز',
      'Discover the Future\nof High Performance': 'اكتشف مستقبل الأداء العالي',
      'Discover the Future\nof Performance': 'اكتشف مستقبل الأداء',
      'Explore premium curated listings with instant local details.': 'استكشف قوائم منسقة متميزة مع تفاصيل محلية فورية.',
      'Search for Tesla, M4, Porsche...': 'ابحث عن تسلا، إم4، بورش...',

      // Search Tab
      'Find Vehicles': 'البحث عن مركبات',
      'Search brand, model, description...': 'البحث عن الماركة، الموديل، الوصف...',
      'Showing {0} results': 'عرض {0} من النتائج',
      'Showing {0} result': 'عرض نتيجة واحدة',
      'Reset Filters': 'إعادة ضبط الفلاتر',
      'No Vehicles Found': 'لم يتم العثور على مركبات',
      'Try broadening your search query or loosening your filters.': 'جرّب توسيع استعلام البحث أو تخفيف الفلاتر.',
      'Reset All Filters': 'إعادة ضبط جميع الفلاتر',
      'Apply Filters': 'تطبيق الفلاتر',

      // Filters Widget
      'Filters': 'الفلاتر',
      'Clear All': 'مسح الكل',
      'BRAND': 'الماركة',
      'All Brands': 'جميع الماركات',
      'PRICE RANGE': 'نطاق السعر',
      'YEAR RANGE': 'نطاق السنة',
      'BODY COLOR': 'لون الهيكل',
      'Select Color': 'اختر اللون',
      'Select Transmission': 'اختر ناقل الحركة',
      'Select Fuel Type': 'اختر نوع الوقود',
      'All colors': 'جميع الألوان',
      'All transmissions': 'جميع نواقل الحركة',
      'All fuel types': 'جميع أنواع الوقود',

      // Add Listing Tab
      'Sell Your Car': 'بع سيارتك',
      'Listing Information': 'معلومات القائمة',
      'Provide detailed specifications to attract premium buyers.': 'قدم مواصفات تفصيلية لجذب المشترين المتميزين.',
      'Brand *': 'الماركة *',
      'Please select a brand': 'يرجى اختيار الماركة',
      'Model *': 'الموديل *',
      'Please enter a model': 'يرجى إدخال الموديل',
      'e.g. Model Y, GT3 RS, Mustang': 'مثال: Model Y، GT3 RS، Mustang',
      'Year *': 'السنة *',
      'e.g. 2024': 'مثال: 2024',
      'Enter year (1900-2026)': 'أدخل السنة (1900-2026)',
      'Price (\$) *': 'السعر (\$) *',
      'e.g. 45000': 'مثال: 45000',
      'Enter valid price': 'أدخل سعراً صالحاً',
      'Mileage (mi) *': 'المسافة المقطوعة (ميل) *',
      'e.g. 15000': 'مثال: 15000',
      'Enter mileage': 'أدخل المسافة المقطوعة',
      'Engine Size / Power': 'حجم المحرك / القوة',
      'e.g. 3.0L Twin-Turbo': 'مثال: 3.0L Twin-Turbo',
      'Please specify engine specs': 'يرجى تحديد مواصفات المحرك',
      'Vehicle Images': 'صور المركبة',
      'Use premium brand photo preset (Recommended)': 'استخدم الصورة المحددة مسبقاً للماركة المتميزة (موصى به)',
      'Custom Image URL': 'رابط الصورة المخصصة',
      'Please enter custom image URL': 'يرجى إدخال رابط الصورة المخصصة',
      'Detailed Description': 'الوصف التفصيلي',
      'Describe your car *': 'صف سيارتك *',
      'Highlight options, modifications, history, and status.': 'سلط الضوء على الخيارات والتعديلات والتاريخ والحالة.',
      'Please enter a description': 'يرجى إدخال الوصف',
      'Seller Contact Details': 'تفاصيل الاتصال بالبائع',
      'Full Name': 'الاسم الكامل',
      'Phone Number': 'رقم الهاتف',
      'Email Address': 'البريد الإلكتروني',
      'Publish Listing': 'نشر الإعلان',
      'Listing published successfully!': 'تم نشر الإعلان بنجاح!',
      'Failed to publish listing. Please try again.': 'فشل نشر الإعلان. يرجى المحاولة مرة أخرى.',

      // Saved Tab
      'Saved Vehicles': 'المركبات المحفوظة',
      'No Saved Vehicles': 'لا توجد مركبات محفوظة',
      'Tap the heart icon on any vehicle to add it to your saved garage list.': 'اضغط على أيقونة القلب في أي مركبة لإضافتها إلى قائمة المرآب المحفوظة الخاصة بك.',
      'Explore Vehicles': 'استكشاف المركبات',

      // My Garage Tab
      'My Garage Listings': 'قوائم مرأبي',
      'Garage is Empty': 'المرآب فارغ',
      'List your vehicle on AutoSphere to sell it at the best market value.': 'اعرض مركبتك على AutoSphere لبيعها بأفضل قيمة في السوق.',
      'Sell Your Car Now': 'بع سيارتك الآن',
      'Delete Listing': 'حذف الإعلان',
      'Are you sure you want to permanently delete your listing for {0}?': 'هل أنت متأكد أنك تريد حذف إعلانك لـ {0} نهائياً؟',
      'Cancel': 'إلغاء',
      'Delete': 'حذف',
      'Listing deleted successfully.': 'تم حذف الإعلان بنجاح.',
      'Failed to delete listing.': 'فشل حذف الإعلان.',

      // Detail Screen
      'Asking Price: ': 'السعر المطلوب: ',
      'Seller Description': 'وصف البائع',
      'Contact Seller': 'الاتصال بالبائع',
      'Authorized Private Seller': 'بائع خاص معتمد',
      'Call': 'اتصال',
      'Email': 'بريد إلكتروني',
      'Make Offer': 'تقديم عرض',
      'Close': 'إغلاق',
      'Your Offer (\$)': 'عرضك (\$)',
      'Send Offer': 'إرسال العرض',
      'Your offer of {0} has been sent to {1}!': 'تم إرسال عرضك البالغ {0} إلى {1}!',
      'In a real app, this would open the native device client for phone/email.': 'في التطبيق الحقيقي، سيؤدي هذا إلى فتح العميل الأصلي للجهاز للهاتف/البريد الإلكتروني.',

      // Picker UI
      'Language': 'اللغة',
      'Select Language': 'اختر اللغة',
      'English': 'English',
      'Arabic': 'العربية',
      'Kurdish (Sorani)': 'الكوردية (الـسورانية)',

      // Brands
      'Tesla': 'تسلا',
      'Porsche': 'بورش',
      'BMW': 'بي إم دبليو',
      'Mercedes-Benz': 'مرسيدس بنز',
      'Audi': 'أودي',
      'Toyota': 'تويوتا',
      'Ford': 'فورد',
      'Chevrolet': 'شيفروليه',
      'Honda': 'هوندا',
      'Nissan': 'نيسان',
      'Lexus': 'لكزس',
      'Land Rover': 'لاند روفر',

      // Colors
      'White': 'أبيض',
      'Black': 'أسود',
      'Slate Gray': 'رمادي داكن',
      'Metallic Silver': 'فضي معدني',
      'Crimson Red': 'أحمر قرمزي',
      'Deep Blue': 'أزرق داكن',
      'British Racing Green': 'أخضر سباقات بريطاني',
      'Yellow Gold': 'ذهبي أصفر',
      'Bronze': 'برونزي',
      'Orange': 'برتقالي',

      // Transmissions
      'Automatic': 'أوتوماتيكي',
      'Manual': 'يدوي',
      'Dual-Clutch (DCT)': 'قابض مزدوج (DCT)',
      'CVT': 'ناقل حركة CVT',

      // Fuel Types
      'Petrol': 'بنزين',
      'Diesel': 'ديزل',
      'Electric': 'كهربائي',
      'Hybrid': 'هجين',
      'Plug-in Hybrid': 'هجين قابل للشحن',
    },
    'ckb': {
      // Navigation
      'Explore': 'گەڕان',
      'Search': 'گەڕان بەدوای',
      'Sell Car': 'فرۆشتنی ئۆتۆمبێل',
      'Saved': 'پارێزراو',
      'My Garage': 'گەراجەکەم',
      'AutoSphere': 'ئۆتۆسفیەر',

      // General / Detail Card
      'Details': 'وردەکارییەکان',
      'PRICE': 'نرخ',
      'Mileage': 'کیلۆمەتراژ',
      'Transmission': 'گێڕ',
      'Fuel Type': 'جۆری سووتەمەنی',
      'Exterior Color': 'ڕەنگی دەرەوە',
      'Year': 'ساڵ',
      'Engine / Motor': 'بزوێنەر / مۆتۆر',
      'Image unavailable': 'وێنەکە بەردەست نییە',
      'miles': 'میل',
      'mi': 'میل',

      // Explore Tab
      'Browse by Brand': 'گەڕان بەپێی مارکە',
      'View All': 'بینینی هەمووی',
      'Featured Vehicles': 'ئۆتۆمبێلە دیارەکان',
      'No listings available. Add a new listing!': 'هیچ لیستێک بەردەست نییە. لیستێکی نوێ زیاد بکە!',
      'Premium Dealership': 'پێشانگای ناوازە',
      'Discover the Future\nof High Performance': 'داهاتووی کارامەیی بەرز بدۆزەرەوە',
      'Discover the Future\nof Performance': 'داهاتووی کارامەیی بدۆزەرەوە',
      'Explore premium curated listings with instant local details.': 'گەڕان بکە لە نێوان لیستە دەستنیشانکراوە نایابەکان لەگەڵ وردەکارییە ناوخۆییە خێراکان.',
      'Search for Tesla, M4, Porsche...': 'بگەڕێ بۆ تێسلا، ئێم٤، پۆرشە...',

      // Search Tab
      'Find Vehicles': 'دۆزینەوەی ئۆتۆمبێل',
      'Search brand, model, description...': 'بگەڕێ بۆ مارکە، مۆدێل، وەسف...',
      'Showing {0} results': 'پیشاندانی {0} ئەنجام',
      'Showing {0} result': 'پیشاندانی یەک ئەنجام',
      'Reset Filters': 'سفرکردنەوەی فلتەرەکان',
      'No Vehicles Found': 'هیچ ئۆتۆمبێلێک نەدۆزرایەوە',
      'Try broadening your search query or loosening your filters.': 'هەوڵ بدە گەڕانەکەت فراوانتر بکەیت یان فلتەرەکانت ئاسانتر بکەیت.',
      'Reset All Filters': 'سفرکردنەوەی هەموو فلتەرەکان',
      'Apply Filters': 'جێبەجێکردنی فلتەرەکان',

      // Filters Widget
      'Filters': 'فلتەرەکان',
      'Clear All': 'پاککردنەوەی هەمووی',
      'BRAND': 'مارکە',
      'All Brands': 'هەموو مارکەکان',
      'PRICE RANGE': 'مەودای نرخ',
      'YEAR RANGE': 'مەودای ساڵ',
      'BODY COLOR': 'ڕەنگی لەش',
      'Select Color': 'ڕەنگ هەڵبژێرە',
      'Select Transmission': 'گێڕ هەڵبژێرە',
      'Select Fuel Type': 'جۆری سووتەمەنی هەڵبژێرە',
      'All colors': 'هەموو ڕەنگەکان',
      'All transmissions': 'هەموو گێڕەکان',
      'All fuel types': 'هەموو جۆرەکانی سووتەمەنی',

      // Add Listing Tab
      'Sell Your Car': 'ئۆتۆمبێلەکەت بفرۆشە',
      'Listing Information': 'زانیاری لیستکردن',
      'Provide detailed specifications to attract premium buyers.': 'تایبەتمەندییە وردەکان دابین بکە بۆ ڕاکێشانی کڕیارە ناوازەکان.',
      'Brand *': 'مارکە *',
      'Please select a brand': 'تکایە مارکەیەک هەڵبژێرە',
      'Model *': 'مۆدێل *',
      'Please enter a model': 'تکایە مۆدێل بنووسە',
      'e.g. Model Y, GT3 RS, Mustang': 'وەک Model Y، GT3 RS، Mustang',
      'Year *': 'ساڵ *',
      'e.g. 2024': 'وەک ٢٠٢٤',
      'Enter year (1900-2026)': 'ساڵ بنووسە (١٩٠٠-٢٠٢٦)',
      'Price (\$) *': 'نرخ (\$) *',
      'e.g. 45000': 'وەک ٤٥٠٠٠',
      'Enter valid price': 'نرخێکی دروست بنووسە',
      'Mileage (mi) *': 'کیلۆمەتراژ (میل) *',
      'e.g. 15000': 'وەک ١٥٠٠٠',
      'Enter mileage': 'کیلۆمەتراژ بنووسە',
      'Engine Size / Power': 'قەبارەی بزوێنەر / هێز',
      'e.g. 3.0L Twin-Turbo': 'وەک 3.0L Twin-Turbo',
      'Please specify engine specs': 'تکایە تایبەتمەندی بزوێنەر دیاری بکە',
      'Vehicle Images': 'وێنەکانی ئۆتۆمبێل',
      'Use premium brand photo preset (Recommended)': 'بەکارهێنانی وێنەی پێشوەختەی مارکە نایابەکان (پێشنیارکراوە)',
      'Custom Image URL': 'بەستەری وێنەی تایبەت',
      'Please enter custom image URL': 'تکایە بەستەری وێنەی تایبەت بنووسە',
      'Detailed Description': 'وەسفی ورد',
      'Describe your car *': 'ئۆتۆمبێلەکەت وەسف بکە *',
      'Highlight options, modifications, history, and status.': 'بژاردەکان، دەستکارییەکان، مێژوو، و بارودۆخ دیاری بکە.',
      'Please enter a description': 'تکایە وەسفێک بنووسە',
      'Seller Contact Details': 'زانیاری پەیوەندی فرۆشیار',
      'Full Name': 'ناوی تەواو',
      'Phone Number': 'ژمارەی تەلەفۆن',
      'Email Address': 'ناونیشانی ئیمەیڵ',
      'Publish Listing': 'بڵاوکردنەوەی لیستەکە',
      'Listing published successfully!': 'لیستەکە بە سەرکەوتوویی بڵاوکرایەوە!',
      'Failed to publish listing. Please try again.': 'بڵاوکردنەوەی لیستەکە سەرکەوتوو نەبوو. تکایە دووبارە هەوڵ بدەرەوە.',

      // Saved Tab
      'Saved Vehicles': 'ئۆتۆمبێلە پارێزراوەکان',
      'No Saved Vehicles': 'هیچ ئۆتۆمبێلێکی پارێزراو نییە',
      'Tap the heart icon on any vehicle to add it to your saved garage list.': 'لێدانی ئایکۆنی دڵ لەسەر هەر ئۆتۆمبێلێک بۆ زیادکردنی بۆ لیستی گەراجی پارێزراوت.',
      'Explore Vehicles': 'گەڕان بەدوای ئۆتۆمبێلدا',

      // My Garage Tab
      'My Garage Listings': 'لیستەکانی گەراجی من',
      'Garage is Empty': 'گەراجەکە بەتاڵە',
      'List your vehicle on AutoSphere to sell it at the best market value.': 'ئۆتۆمبێلەکەت لە AutoSphere لیست بکە بۆ فرۆشتنی بە باشترین بەهای بازاڕ.',
      'Sell Your Car Now': 'ئێستا ئۆتۆمبێلەکەت بفرۆشە',
      'Delete Listing': 'سڕینەوەی لیست',
      'Are you sure you want to permanently delete your listing for {0}?': 'دڵنیای لە سڕینەوەی هەمیشەیی لیستی {0}؟',
      'Cancel': 'پاشگەزبوونەوە',
      'Delete': 'سڕینەوە',
      'Listing deleted successfully.': 'لیستەکە بە سەرکەوتوویی سڕایەوە.',
      'Failed to delete listing.': 'سڕینەوەی لیستەکە سەرکەوتوو نەبوو.',

      // Detail Screen
      'Asking Price: ': 'نرخی داواکراو: ',
      'Seller Description': 'وەسفی فرۆشیار',
      'Contact Seller': 'پەیوەندی بە فرۆشیارەوە بکە',
      'Authorized Private Seller': 'فرۆشیاری تایبەتی ڕێگەپێدراو',
      'Call': 'پەیوەندی تەلەفۆنی',
      'Email': 'ئیمەیڵ',
      'Make Offer': 'پێشکەشکردنی نرخ',
      'Close': 'داخستن',
      'Your Offer (\$)': 'پێشنیازی تۆ (\$)',
      'Send Offer': 'ناردنی نرخ',
      'Your offer of {0} has been sent to {1}!': 'پێشنیازی تۆ بۆ {0} نێردرا بۆ {1}!',
      'In a real app, this would open the native device client for phone/email.': 'لە ئەپێکی ڕاستەقینەدا، ئەمە بەرنامەی تەلەفۆن یان ئیمەیڵی ئامێرەکە دەکاتەوە.',

      // Picker UI
      'Language': 'زمان',
      'Select Language': 'زمان هەڵبژێرە',
      'English': 'English',
      'Arabic': 'العربية',
      'Kurdish (Sorani)': 'کوردیی سۆرانی',

      // Brands
      'Tesla': 'تێسلا',
      'Porsche': 'پۆرشە',
      'BMW': 'بی ئێم دەبلیو',
      'Mercedes-Benz': 'مێرسیدس بێنز',
      'Audi': 'ئۆدی',
      'Toyota': 'تۆیۆتا',
      'Ford': 'فۆرد',
      'Chevrolet': 'شێڤرۆلێت',
      'Honda': 'هۆندا',
      'Nissan': 'نیسان',
      'Lexus': 'لێکسس',
      'Land Rover': 'لاند ڕۆڤەر',

      // Colors
      'White': 'سپی',
      'Black': 'ڕەش',
      'Slate Gray': 'خۆڵەمێشی',
      'Metallic Silver': 'زیوی',
      'Crimson Red': 'سوور',
      'Deep Blue': 'شینی تۆخ',
      'British Racing Green': 'سەوزی پێشبڕکێ',
      'Yellow Gold': 'زێڕینی زەرد',
      'Bronze': 'برۆنزی',
      'Orange': 'پرتەقاڵی',

      // Transmissions
      'Automatic': 'ئۆتۆماتیک',
      'Manual': 'دەستی',
      'Dual-Clutch (DCT)': 'دوو کلاچ (DCT)',
      'CVT': 'سی ڤی تی',

      // Fuel Types
      'Petrol': 'بەنزین',
      'Diesel': 'دێزل',
      'Electric': 'کارەبایی',
      'Hybrid': 'هایبرید',
      'Plug-in Hybrid': 'پڵەک-ئین هایبرید',
    },
  };

  static String translate(String localeCode, String key, {List<String>? args}) {
    final lang = _localizedValues[localeCode] ?? _localizedValues['en']!;
    String val = lang[key] ?? key;
    if (args != null) {
      for (int i = 0; i < args.length; i++) {
        val = val.replaceAll('{$i}', args[i]);
      }
    }
    return val;
  }
}

extension LocalizationExtension on String {
  String tr(BuildContext context, {List<String>? args}) {
    final provider = Provider.of<MarketplaceProvider>(context);
    return LocalizationService.translate(provider.currentLocaleCode, this, args: args);
  }
}
