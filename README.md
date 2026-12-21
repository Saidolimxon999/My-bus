# My Bus — Smart Transport Platform

My Bus is a responsive Uzbek-language public transport web prototype.

## Included
- Responsive dark-glass interface for mobile and desktop
- OpenStreetMap-powered interactive map
- Sample bus markers and route cards (clearly labelled demo data)
- Browser geolocation button
- Route search interaction (prototype)
- Demo QR ticket screen
- Local passenger preferences saved in the browser
- AI assistant and admin-panel UI placeholders

## Important status
This repository currently contains a frontend prototype. Real-time bus positions, official route/stop feeds, ticket payments, user accounts, AI responses, driver tools, and secure admin operations are **not connected**. Do not treat sample bus markers or arrival estimates as live transit information.

## Run
Open `index.html` in a browser, or enable GitHub Pages for the `main` branch and `/(root)`.

The map uses Leaflet and OpenStreetMap tiles and therefore needs an internet connection.


## Jonli avtobus va yo‘lovchi so‘rovlari
- `Jonli avtobus` bo‘limida avtobus raqami bo‘yicha qidiruv interfeysi mavjud.
- Yo‘lovchi bekat, avtobus raqami va chiqadigan odamlar sonini yuborishi mumkin.
- Haydovchi panelida shu brauzerda saqlangan demo so‘rovlar jamlanadi.
- Haydovchi qurilmasining GPS ruxsatini tekshiruvchi demo tugma qo‘shilgan.

### Hozirgi cheklov
Bu funksiyalar hali turli telefonlar o‘rtasida real vaqt rejimida sinxronlanmaydi. Hozircha so‘rovlar `localStorage` ichida faqat shu brauzerda saqlanadi, GPS koordinatalari esa serverga yuborilmaydi. Haqiqiy tizim uchun Supabase loyihasini yaratish, `supabase/schema.sql` ni ishga tushirish, autentifikatsiya, haydovchi rollari, avtobus-raqam biriktirish va Supabase Realtime ulash talab qilinadi. Haydovchilar GPS uzatishni faqat avtobus boshqarayotgan paytda va ruxsat bilan yoqishi kerak. Supabase `service_role` kalitini hech qachon frontendga joylamang.
