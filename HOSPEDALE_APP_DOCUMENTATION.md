# ?? Hospedale App — ÊæËíŞ ÔÇãá ááÊØÈíŞ

> **Base URL:** `https://admin.hospedale.com/api/v1/`
> **ÇáãäÕÉ:** Flutter (iOS / Android)
> **ÇáÃÏæÇÑ:** Patient (ãÑíÖ) | Doctor (ØÈíÈ/ããÑÖ/ãÒæÏ ÎÏãÉ)

---

## ?? ÌÏæá ÇáãÍÊæíÇÊ

1. äÙÑÉ ÚÇãÉ Úáì ÇáÊØÈíŞ
2. ÑÍáÉ ÇáÊÓÌíá æÇáãÕÇÏŞÉ
3. æÇÌåÉ ÇáãÑíÖ - ßÇãáÉ
4. æÇÌåÉ ÇáÏßÊæÑ - ßÇãáÉ
5. äÙÇã ÇáÅÔÚÇÑÇÊ
6. ÌÏæá ßá API Endpoints

---

## ?? äÙÑÉ ÚÇãÉ

Hospedale åæ ÊØÈíŞ ÕÍí ãÊßÇãá íÑÈØ Èíä **ÇáãÑÖì** æ**ãÒæÏí ÇáÎÏãÇÊ ÇáÕÍíÉ** (ÃØÈÇÁ¡ ããÑÖæä¡ ãÑÇßÒ ÊÕæíÑ¡ ÅáÎ). íÊíÍ ÍÌÒ ÇáÒíÇÑÇÊ ÇáãäÒáíÉ æÅÏÇÑÉ ÇáÓÌáÇÊ ÇáØÈíÉ æÇáÊæÇÕá ÇáãÈÇÔÑ Èíä ÇáãÑíÖ æÇáØÈíÈ.

### ÇáÃÏæÇÑ İí ÇáäÙÇã:
| ÇáÏæÑ | ÇáæÕİ |
|-------|--------|
| `patient` | ãÑíÖ íØáÈ ÎÏãÇÊ ØÈíÉ |
| `doctor` / `nurse` / `provider` | ãÒæÏ ÎÏãÉ ØÈíÉ íÓÊŞÈá ÇáØáÈÇÊ |

---

## ?? ÇáãÕÇÏŞÉ

### 1. ÔÇÔÉ ÇáÜ Onboarding
ÚäÏ İÊÍ ÇáÊØÈíŞ áÃæá ãÑÉ¡ íÑì ÇáãÓÊÎÏã ÔÇÔÇÊ ÊÚÑíİíÉ ÊÔÑÍ ããíÒÇÊ ÇáÊØÈíŞ.

### 2. ÇáÊÓÌíá (Register)
**POST** `/api/v1/register`

| ÇáÍŞá | ÇáäæÚ | ãØáæÈ | ÇáæÕİ |
|-------|-------|--------|--------|
| name | String | ? | ÇáÇÓã ÇáßÇãá |
| email | String | ? | ÇáÈÑíÏ ÇáÅáßÊÑæäí |
| phone | String | ? | ÑŞã ÇáåÇÊİ |
| password | String | ? | ßáãÉ ÇáãÑæÑ |
| password_confirmation | String | ? | ÊÃßíÏ ßáãÉ ÇáãÑæÑ |
| role | String | ? | patient Ãæ doctor |
| id_number | String | ? | ÑŞã ÇáåæíÉ ÇáæØäíÉ |
| date_of_birth | String | ? | ÊÇÑíÎ ÇáãíáÇÏ |
| gender | String | ? | ÇáÌäÓ (male / female) |
| fcm_token | String | ? | ÑãÒ ÇáÅÔÚÇÑÇÊ |
| address | String | ? | ÇáÚäæÇä |
| location[latitude] | Double | ? | ÎØ ÇáÚÑÖ |
| location[longitude] | Double | ? | ÎØ ÇáØæá |
| payment_method | String | ? | ØÑíŞÉ ÇáÏİÚ |

### 3. ÊÓÌíá ÇáÏÎæá (Login)
**POST** `/api/v1/login`

| ÇáÍŞá | ÇáäæÚ | ãØáæÈ |
|-------|-------|--------|
| email | String | ? |
| password | String | ? |

### 4. ÊÓÌíá ÇáÏÎæá ÈÜ Google
**POST** `/api/v1/login/google`

| ÇáÍŞá | ÇáæÕİ |
|-------|--------|
| google_id | ãÚÑİ ÌæÌá |
| name | ÇáÇÓã |
| email | ÇáÈÑíÏ ÇáÅáßÊÑæäí |
| id_token | ÑãÒ ÌæÌá |
| date_of_birth | ÊÇÑíÎ ÇáãíáÇÏ |
| gender | ÇáÌäÓ |
| fcm_token | ÑãÒ ÇáÅÔÚÇÑÇÊ |

### 5. ÊÓÌíá ÇáÏÎæá ÈÜ Apple
**POST** `/api/v1/login/apple`
(äİÓ ÍŞæá ÌæÌá æáßä apple_id ÈÏáÇğ ãä google_id)

### 6. äÓíÇä ßáãÉ ÇáãÑæÑ
**POST** `/api/v1/forget-password`

### 7. ÇáÊÍŞŞ ãä ÇáÜ OTP
**POST** `/api/v1/otp-verification`

### 8. ÅÚÇÏÉ ÊÚííä ßáãÉ ÇáãÑæÑ
**POST** `/api/v1/reset-password`

### 9. ÊÓÌíá ÇáÎÑæÌ
**POST** `/api/v1/logout`

---

## ?? æÇÌåÉ ÇáãÑíÖ

### ?? ÇáÕİÍÉ ÇáÑÆíÓíÉ (Home)

#### ÇÓÊÚÑÇÖ ÇáÊÎÕÕÇÊ
**GET** `/api/v1/specializations`
íÚÑÖ ŞÇÆãÉ ÈÌãíÚ ÇáÊÎÕÕÇÊ ÇáØÈíÉ ÇáãÊÇÍÉ.

#### ÇÓÊÚÑÇÖ ÇáÎÏãÇÊ
**GET** `/api/v1/services?category_id={id}`

#### ÊİÇÕíá ÎÏãÉ æÇÍÏÉ
**GET** `/api/v1/services/{serviceId}`

---

### ?? ÃäæÇÚ ÇáÍÌÒ (Booking Flow)

| äæÚ ÇáÍÌÒ | API Endpoint | ÇáæÕİ |
|-----------|-------------|--------|
| ÍÌÒ ÓÑíÚ | POST /quick-booking | ÍÌÒ ÚÇã ÓÑíÚ |
| ÍÌÒ ãÚ ÏßÊæÑ | POST /bookings | ÇÎÊíÇÑ ÏßÊæÑ ÈÚíäå |
| ÒíÇÑÉ ããÑÖ | POST /book-nurse-visit | ããÑÖ ãäÒáí |
| ÊÕæíÑ ØÈí | POST /book-imagining-visit | ÃÔÚÉ æÊÕæíÑ |
| ØÈ ÚÙÇã | POST /book-orthopedist-visit | ÒíÇÑÉ ÃÎÕÇÆí ÚÙÇã |
| ÑÚÇíÉ ãäÒáíÉ | POST /book-home-care | ÑÚÇíÉ ãäÒáíÉ ÚÇãÉ |

ÍŞæá ÇáÍÌÒ: date, time, service_id, specialization_id, address, latitude, longitude, notes, family_member_id, payment_method

ãÑÇÍá Booking Flow:
ÇÎÊíÇÑ ÇáÎÏãÉ ? ÇÎÊíÇÑ ÇáÊÇÑíÎ æÇáæŞÊ ? ÇáÊŞííã ÇáØÈí (Medical Assessment) ? ÇÎÊíÇÑ ØÑíŞÉ ÇáÏİÚ ? ÇáÏİÚ æÇáÊÃßíÏ ? ÊÊÈÚ ÇáÒíÇÑÉ (Live Tracking) ? ÇáÏİÚ ÇáäåÇÆí ÈÚÏ ÇáÎÏãÉ (Checkout)

---

### ?? ÍÌæÒÇÊí (My Bookings)

#### ŞÇÆãÉ ÇáÍÌæÒÇÊ
**GET** `/api/v1/my-bookings?type={type}`
ÃäæÇÚ type: upcoming, active, completed, cancelled

#### ÊÇÑíÎ ÇáÍÌæÒÇÊ
**GET** `/api/v1/patient/history`

#### ÊİÇÕíá ÍÌÒ æÇÍÏ
**GET** `/api/v1/my-bookings/{id}`

#### ÅáÛÇÁ ÍÌÒ
**PATCH** `/api/v1/bookings/{id}/cancel`

#### ÊŞííã ÇáÎÏãÉ ÈÚÏ ÇáÇäÊåÇÁ
**POST** `/api/v1/bookings/{id}/review`

#### ÇáÏİÚ (Checkout)
**POST** `/api/v1/payments/checkout`
ÇáÍŞæá: visit_id, method, amount

---

### ?? ÇáãÍÇÏËÇÊ (Chat)

#### ŞÇÆãÉ ÇáãÍÇÏËÇÊ
**GET** `/api/v1/chats`

#### ÑÓÇÆá ãÍÇÏËÉ ãÚíäÉ
**GET** `/api/v1/chats/{id}/msgs`

#### ÅÑÓÇá ÑÓÇáÉ
**POST** `/api/v1/chats/send`
ÇáÍŞæá: receiver_id, body, chat_id

#### ÃØÈÇÆí (ááãÍÇÏËÉ)
**GET** `/api/v1/patient/my-doctors`

#### ÈÏÁ ãÍÇÏËÉ ÌÏíÏÉ
**POST** `/api/v1/add/chat`
ÇáÍŞæá: doctor_id, message
ãáÇÍÙÉ: ááÊæÇÕá ãÚ ÇáÏÚã ÃÖİ chat_type: support

---

### ???????? ÃİÑÇÏ ÇáÚÇÆáÉ (Family Members)

#### ŞÇÆãÉ ÃİÑÇÏ ÇáÚÇÆáÉ
**GET** `/api/v1/patient/family`

ÇáÈíÇäÇÊ ÇáãõÚÇÏÉ: id, full_name, date_of_birth, age, gender, relationship, phone, blood_type, allergies, notes, national_id, id_number

#### ÅÖÇİÉ İÑÏ ÚÇÆáÉ
**POST** `/api/v1/patient/family`

ÇáÍŞæá: full_name, relationship, date_of_birth, gender, national_id, phone, blood_type, allergies, notes

#### ÊÚÏíá İÑÏ ÚÇÆáÉ
**PUT** `/api/v1/patient/family/{id}`

#### ÍĞİ İÑÏ ÚÇÆáÉ
**DELETE** `/api/v1/patient/family/{id}`

---

### ?? ÇáÍÓÇÓíÇÊ (Allergies)

#### ÌãíÚ ÃäæÇÚ ÇáÍÓÇÓíÉ (ãä ÇáäÙÇã)
**GET** `/api/v1/allergies`

#### ÍÓÇÓíÇÊ ÇáãÑíÖ
**GET** `/api/v1/patient/allergies`

#### ÅÖÇİÉ ÍÓÇÓíÉ
**POST** `/api/v1/patient/allergies`

ÇáÍŞæá: allergy_id, severity (mild/moderate/severe), reaction

ãáÇÍÙÉ: ÚäÏ ÇÎÊíÇÑ "ÃÎÑì" íßÊÈ ÇáãÑíÖ ÇÓã ãÎÕÕ íõÍİÙ İí reaction ÈÕíÛÉ: "ÇÓã ÇáÍÓÇÓíÉ: æÕİ ÇáÊİÇÚá"

#### ÍĞİ ÍÓÇÓíÉ
**DELETE** `/api/v1/patient/allergies/{id}`

---

### ?? ÇáÓÌá ÇáØÈí ÇáÅáßÊÑæäí (EMR)
**GET** `/api/v1/patient/emr`

íÚÑÖ Çáãáİ ÇáØÈí ÇáßÇãá: ÇáÈíÇäÇÊ ÇáÔÎÕíÉ¡ ÇáÍÓÇÓíÇÊ¡ ÇáÊÔÎíÕÇÊ¡ ÇáÚáÇÌÇÊ.

---

### ?? ÇáÚáÇãÇÊ ÇáÍíæíÉ (Vital Signs)

#### ŞÇÆãÉ ÇáŞíÇÓÇÊ
**GET** `/api/v1/patient/vitals?page={page}`

#### ÃÍÏË ŞíÇÓ
**GET** `/api/v1/patient/vitals/latest`

#### ÊİÇÕíá ŞíÇÓ
**GET** `/api/v1/patient/vitals/{id}`

#### ÅÖÇİÉ ŞíÇÓ ÌÏíÏ
**POST** `/api/v1/patient/vitals`

| ÇáÍŞá | ÇáæÕİ | ãØáæÈ |
|-------|--------|--------|
| temp_c | ÏÑÌÉ ÇáÍÑÇÑÉ (ÓíáÒíæÓ) | ? |
| bp_systolic | ÖÛØ ÇáÏã ÇáÇäŞÈÇÖí | ? |
| bp_diastolic | ÖÛØ ÇáÏã ÇáÇäÈÓÇØí | ? |
| heart_rate | ãÚÏá ÖÑÈÇÊ ÇáŞáÈ | ? |
| spo2 | ÊÔÈÚ ÇáÃæßÓÌíä | ? |
| weight_kg | ÇáæÒä (ßíáæÌÑÇã) | ? |
| glucose_mgdl | ãÓÊæì ÇáÓßÑ | ? |
| pain_score | ãŞíÇÓ ÇáÃáã (0-10) | ? |
| clinical_notes | ãáÇÍÙÇÊ ÓÑíÑíÉ | ? |

#### ÍĞİ ŞíÇÓ
**DELETE** `/api/v1/patient/vitals/{id}`

---

### ?? ÇáäãÇĞÌ ÇáÓÑíÑíÉ (Clinical Forms)

#### ÌãíÚ ÇáäãÇĞÌ
**GET** `/api/v1/clinical-forms`

#### ÊİÇÕíá äãæĞÌ
**GET** `/api/v1/clinical-forms/{formId}`

#### ÇÓÊãÇÑÇÊí ÇáãõŞÏóøãÉ
**GET** `/api/v1/clinical-forms/my-submissions`

#### ÊİÇÕíá ÇÓÊãÇÑÉ
**GET** `/api/v1/clinical-forms/my-submissions/{submissionId}`

#### ÊŞÏíã äãæĞÌ
**POST** `/api/v1/clinical-forms/{formId}/submit`
ÇáÍŞæá: answers[], status = submitted

#### ÊÚÏíá ÇÓÊãÇÑÉ
**PUT** `/api/v1/clinical-forms/my-submissions/{submissionId}`

#### ÍĞİ ÇÓÊãÇÑÉ
**DELETE** `/api/v1/clinical-forms/my-submissions/{submissionId}`

---

### ?? ÇáãáİÇÊ ÇáØÈíÉ (Medical Files)

#### ÚÑÖ ÇáãáİÇÊ
**GET** `/api/v1/medical-files`

#### ÑİÚ ãáİ ØÈí
**POST** `/api/v1/medical-files` (multipart)
ÇáÍŞæá: file, title, category, description

---

### ?? ÇáÈíÇäÇÊ ÇáØÈíÉ (Medical Data)

#### ÇÓÊÚÑÇÖ ÇáÈíÇäÇÊ
**GET** `/api/v1/medical-data`

#### ÅÖÇİÉ ÈíÇäÇÊ ØÈíÉ
**POST** `/api/v1/medical-data`

ÇáÍŞæá: temp_c, bp_systolic, bp_diastolic, heart_rate, spo2, weight_kg, height, glucose_mgdl, clinical_notes

---

### ?? ÇáãæÇŞÚ ÇáãÍİæÙÉ

#### ÚÑÖ ÇáãæÇŞÚ
**GET** `/api/v1/saved-locations`

#### ÅÖÇİÉ ãæŞÚ
**POST** `/api/v1/saved-locations`
ÇáÍŞæá: label, address, latitude, longitude, is_default (0/1)

---

### ?? Çáãáİ ÇáÔÎÕí ááãÑíÖ

#### ÚÑÖ Çáãáİ ÇáÔÎÕí
**GET** `/api/v1/get-profile`

#### ÊÍÏíË Çáãáİ ÇáÔÎÕí
**PUT** `/api/v1/update-profile`

#### ÇáÊÍŞŞ ãä ÇáåæíÉ
**POST** `/api/v1/verify-identity` (multipart)
ÇáÍŞæá: id_number, attachment (ÕæÑÉ ÇáåæíÉ)

---

### ?? ÇáÅÚÏÇÏÇÊ (Settings)

| ÇáÎíÇÑ | ÇáæÕİ |
|--------|--------|
| ?? Çáãáİ ÇáÔÎÕí | ÊÚÏíá ÇáÈíÇäÇÊ ÇáÔÎÕíÉ |
| ?? ÇáÚáÇãÇÊ ÇáÍíæíÉ | ãÊÇÈÚÉ ÇáŞíÇÓÇÊ |
| ?? ÇáãáİÇÊ ÇáØÈíÉ | ÑİÚ æÚÑÖ ÇáÊŞÇÑíÑ |
| ?? ÇáÓÌá ÇáØÈí | EMR ÇáßÇãá |
| ?? ÇáäãÇĞÌ ÇáÓÑíÑíÉ | ãáÁ ÇáÇÓÊãÇÑÇÊ |
| ?? ÇáÈíÇäÇÊ ÇáØÈíÉ | ÈíÇäÇÊ ŞíÇÓíÉ |
| ?? ÇáãæÇŞÚ ÇáãÍİæÙÉ | ÅÏÇÑÉ ÇáÚäÇæíä |
| ?????? ÃİÑÇÏ ÇáÚÇÆáÉ | ÅÏÇÑÉ ÃİÑÇÏ ÇáÚÇÆáÉ |
| ?? ÇáÍÓÇÓíÇÊ | ÅÏÇÑÉ ÇáÍÓÇÓíÇÊ |
| ?? ÊæÇÕá ãÚäÇ | GET /api/v1/contact-us |
| ? ÇáÊŞííãÇÊ | ÅÑÓÇá ÊŞííã ááÊØÈíŞ |
| ?? ÏÚæÉ ÕÏíŞ | POST /api/v1/invite-friend |
| ?? ÓíÇÓÉ ÇáÎÕæÕíÉ | ÚÑÖ ÇáÓíÇÓÉ |
| ?? ÔÑæØ ÇáÇÓÊÎÏÇã | ÚÑÖ ÇáÔÑæØ |
| ?? Úä ÇáÊØÈíŞ | ãÚáæãÇÊ ÇáÅÕÏÇÑ |
| ??? ÍĞİ ÇáÍÓÇÈ | POST /api/v1/delete-account |

---

## ???? æÇÌåÉ ÇáÏßÊæÑ

### ?? ÇáÕİÍÉ ÇáÑÆíÓíÉ ááÏßÊæÑ

#### ÍÇáÉ ÇáÏßÊæÑ
**GET** `/api/v1/doctor/status`
**PUT** `/api/v1/doctor/status`
ÇáÍŞæá: status (online | offline)

#### ÅÍÕÇÆíÇÊ ÇáÏßÊæÑ
**GET** `/api/v1/doctor/statistics`
íÚÑÖ: ÚÏÏ ÇáÒíÇÑÇÊ¡ ÇáÊŞííãÇÊ¡ ÇáÅíÑÇÏÇÊ¡ ÚÏÏ ÇáãÑÖì

---

### ?? ÇáØáÈÇÊ ÇáãÊÇÍÉ (Available Assignments)

**GET** `/api/v1/available-assignments`
íÚÑÖ ÇáØáÈÇÊ ÇáÌÏíÏÉ ÇáãÊÇÍÉ İí ÇáãäØŞÉ.

#### ŞÈæá ØáÈ
**POST** `/api/v1/accept-assignment`
ÇáÍŞæá: assignment_id

#### ÑİÖ ØáÈ
**POST** `/api/v1/decline-assignment`
ÇáÍŞæá: assignment_id

---

### ?? ÇáØáÈ ÇáäÔØ (Active Assignment)

**GET** `/api/v1/active-assignment`

---

### ??? ÏæÑÉ ÍíÇÉ ÇáÒíÇÑÉ (Visit Lifecycle)

ŞÈæá ÇáØáÈ ? ÇáÇäÊŞÇá Åáì ÇáãæŞÚ ? ÊÓÌíá ÇáæÕæá ? ÈÏÁ ÇáÚáÇÌ ? ÊÓÌíá ÇáÚáÇãÇÊ ÇáÍíæíÉ ? ÅäåÇÁ ÇáÚáÇÌ ? ÊŞÏíã ÇáÊŞÑíÑ ÇáäåÇÆí

#### ÊİÇÕíá ÒíÇÑÉ
**GET** `/api/v1/doctor/visits/{id}`

#### ÊÓÌíá ÇáæÕæá
**PATCH** `/api/v1/doctor/visits/{id}/arrive`
ÇáÍŞæá: latitude, longitude

#### ÈÏÁ ÇáÚáÇÌ
**PATCH** `/api/v1/doctor/visits/{id}/start`

#### ÅäåÇÁ ÇáÚáÇÌ
**PATCH** `/api/v1/doctor/visits/{id}/complete`

#### ÊÊÈÚ ÇáÒíÇÑÉ
**GET** `/api/v1/doctor/visits/{id}/tracking`

#### ÊÓÌíá ÇáÚáÇãÇÊ ÇáÍíæíÉ ááãÑíÖ
**POST** `/api/v1/doctor/visits/{id}/vitals`

ÇáÍŞæá: temp_c, bp_systolic, bp_diastolic, heart_rate, spo2, weight_kg, glucose_mgdl, pain_score, clinical_notes

#### ÊŞÑíÑ ÇáÒíÇÑÉ
**POST** `/api/v1/doctor/visits/{id}/report`

---

### ?? ÇáãÑÖì (Patients)

#### ŞÇÆãÉ ãÑÖì ÇáÏßÊæÑ
**GET** `/api/v1/doctor/patients`

#### ÇáÈÍË Úä ãÑíÖ
**GET** `/api/v1/doctor/patients/search?q={query}`

#### ãáİ ãÑíÖ ßÇãá
**GET** `/api/v1/doctor/patients/{id}`
íÚÑÖ: ÇáÈíÇäÇÊ ÇáÔÎÕíÉ¡ ÇáÍÓÇÓíÇÊ¡ ÇáÚáÇãÇÊ ÇáÍíæíÉ¡ ÇáÓÌá ÇáØÈí¡ ÇáÒíÇÑÇÊ ÇáÓÇÈŞÉ

---

### ?? ÇáÌÏæá ÇáÒãäí æÇáãæÇÚíÏ (Schedule)

#### ÌÏæá ÇáÏßÊæÑ
**GET** `/api/v1/doctor/schedule`

#### ÅÖÇİÉ æŞÊ ãÊÇÍ
**POST** `/api/v1/doctor/slots`

#### ÍĞİ æŞÊ ãÊÇÍ
**DELETE** `/api/v1/doctor/slots/{id}`

---

### ?? ãáİ ÇáÏßÊæÑ (Doctor Profile)

**GET** `/api/v1/doctor/profile`
ÇáÈíÇäÇÊ: name, email, phone, specialization, bio, profile_photo, rating, total_visits

---

## ?? ÇáÅÔÚÇÑÇÊ

#### ÚÑÖ ÇáÅÔÚÇÑÇÊ
**GET** `/api/v1/notifications?page={page}`

#### ÊÚííä ÇáÅÔÚÇÑÇÊ ßãŞÑæÁÉ
**PATCH** `/api/v1/notifications/read`

#### ÍĞİ ÅÔÚÇÑ
**DELETE** `/api/v1/notification/{id}`

---

## ?? ÌÏæá ÇáÜ API ÇáßÇãá

### ?? ÇáãÕÇÏŞÉ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÊÓÌíá ÇáÏÎæá | POST | /login |
| ÊÓÌíá ÇáÏÎæá ÈÌæÌá | POST | /login/google |
| ÊÓÌíá ÇáÏÎæá ÈÜ Apple | POST | /login/apple |
| ÅäÔÇÁ ÍÓÇÈ | POST | /register |
| äÓíÇä ßáãÉ ÇáãÑæÑ | POST | /forget-password |
| ÇáÊÍŞŞ ãä OTP | POST | /otp-verification |
| ÅÚÇÏÉ ÊÚííä ßáãÉ ÇáãÑæÑ | POST | /reset-password |
| ÊÓÌíá ÇáÎÑæÌ | POST | /logout |
| ÍĞİ ÇáÍÓÇÈ | POST | /delete-account |
| ÇáÊÍŞŞ ãä ÇáåæíÉ | POST | /verify-identity |

### ?? ÇáÍÌæÒÇÊ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ŞÇÆãÉ ÇáÍÌæÒÇÊ | GET | /my-bookings?type={type} |
| ÊÇÑíÎ ÇáÍÌæÒÇÊ | GET | /patient/history |
| ÊİÇÕíá ÍÌÒ | GET | /my-bookings/{id} |
| ÅáÛÇÁ ÍÌÒ | PATCH | /bookings/{id}/cancel |
| ÊŞííã ÇáÎÏãÉ | POST | /bookings/{id}/review |
| ÍÌÒ ÓÑíÚ | POST | /quick-booking |
| ÍÌÒ ãÚ ÏßÊæÑ | POST | /bookings |
| ÍÌÒ ããÑÖ | POST | /book-nurse-visit |
| ÍÌÒ ÊÕæíÑ | POST | /book-imagining-visit |
| ÍÌÒ ÚÙÇã | POST | /book-orthopedist-visit |
| ÑÚÇíÉ ãäÒáíÉ | POST | /book-home-care |
| ÇáÏİÚ | POST | /payments/checkout |

### ?????? ÇáÚÇÆáÉ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÚÑÖ ÃİÑÇÏ ÇáÚÇÆáÉ | GET | /patient/family |
| ÅÖÇİÉ İÑÏ | POST | /patient/family |
| ÊÚÏíá İÑÏ | PUT | /patient/family/{id} |
| ÍĞİ İÑÏ | DELETE | /patient/family/{id} |

### ?? ÇáÍÓÇÓíÇÊ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÌãíÚ ÇáÍÓÇÓíÇÊ ÇáãÊÇÍÉ | GET | /allergies |
| ÍÓÇÓíÇÊ ÇáãÑíÖ | GET | /patient/allergies |
| ÅÖÇİÉ ÍÓÇÓíÉ | POST | /patient/allergies |
| ÍĞİ ÍÓÇÓíÉ | DELETE | /patient/allergies/{id} |

### ?? ÇáÚáÇãÇÊ ÇáÍíæíÉ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ŞÇÆãÉ ÇáŞíÇÓÇÊ | GET | /patient/vitals?page={page} |
| ÃÍÏË ŞíÇÓ | GET | /patient/vitals/latest |
| ÊİÇÕíá ŞíÇÓ | GET | /patient/vitals/{id} |
| ÅÖÇİÉ ŞíÇÓ | POST | /patient/vitals |
| ÍĞİ ŞíÇÓ | DELETE | /patient/vitals/{id} |

### ?? ÇáÓÌáÇÊ ÇáØÈíÉ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÇáÓÌá ÇáØÈí ÇáÅáßÊÑæäí | GET | /patient/emr |
| ÇáÈíÇäÇÊ ÇáØÈíÉ | GET | /medical-data |
| ÅÖÇİÉ ÈíÇäÇÊ ØÈíÉ | POST | /medical-data |
| ÇáãáİÇÊ ÇáØÈíÉ | GET | /medical-files |
| ÑİÚ ãáİ ØÈí | POST | /medical-files |

### ?? ÇáäãÇĞÌ ÇáÓÑíÑíÉ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÌãíÚ ÇáäãÇĞÌ | GET | /clinical-forms |
| ÊİÇÕíá äãæĞÌ | GET | /clinical-forms/{formId} |
| ÇÓÊãÇÑÇÊí | GET | /clinical-forms/my-submissions |
| ÊİÇÕíá ÇÓÊãÇÑÉ | GET | /clinical-forms/my-submissions/{id} |
| ÊŞÏíã äãæĞÌ | POST | /clinical-forms/{formId}/submit |
| ÊÚÏíá ÇÓÊãÇÑÉ | PUT | /clinical-forms/my-submissions/{id} |
| ÍĞİ ÇÓÊãÇÑÉ | DELETE | /clinical-forms/my-submissions/{id} |

### ?? ÇáãÍÇÏËÇÊ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ŞÇÆãÉ ÇáãÍÇÏËÇÊ | GET | /chats |
| ÑÓÇÆá ãÍÇÏËÉ | GET | /chats/{id}/msgs |
| ÅÑÓÇá ÑÓÇáÉ | POST | /chats/send |
| ÃØÈÇÆí | GET | /patient/my-doctors |
| ÈÏÁ ãÍÇÏËÉ | POST | /add/chat |

### ?? ÇáãæÇŞÚ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÇáãæÇŞÚ ÇáãÍİæÙÉ | GET | /saved-locations |
| ÅÖÇİÉ ãæŞÚ | POST | /saved-locations |

### ?? ÇáÅÔÚÇÑÇÊ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÚÑÖ ÇáÅÔÚÇÑÇÊ | GET | /notifications?page={page} |
| ÊÚííä ßãŞÑæÁÉ | PATCH | /notifications/read |
| ÍĞİ ÅÔÚÇÑ | DELETE | /notification/{id} |

### ?? ÇáÚÇãÉ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÇáÊÎÕÕÇÊ | GET | /specializations |
| ÇáÎÏãÇÊ | GET | /services?category_id={id} |
| ÊİÇÕíá ÎÏãÉ | GET | /services/{serviceId} |
| ÊæÇÕá ãÚäÇ | GET | /contact-us |
| ÇáÊŞííãÇÊ | GET | /feedback |
| ÅÑÓÇá ÊŞííã | POST | /feedback |
| ÏÚæÉ ÕÏíŞ | POST | /invite-friend |

### ???? ÇáÏßÊæÑ

| ÇáæÕİ | Method | Endpoint |
|-------|--------|----------|
| ÍÇáÉ ÇáÏßÊæÑ | GET | /doctor/status |
| ÊÍÏíË ÇáÍÇáÉ | PUT | /doctor/status |
| ÇáÅÍÕÇÆíÇÊ | GET | /doctor/statistics |
| ãáİ ÇáÏßÊæÑ | GET | /doctor/profile |
| ÇáØáÈÇÊ ÇáãÊÇÍÉ | GET | /available-assignments |
| ÇáØáÈ ÇáäÔØ | GET | /active-assignment |
| ŞÈæá ØáÈ | POST | /accept-assignment |
| ÑİÖ ØáÈ | POST | /decline-assignment |
| ÊİÇÕíá ÒíÇÑÉ | GET | /doctor/visits/{id} |
| ÊÓÌíá ÇáæÕæá | PATCH | /doctor/visits/{id}/arrive |
| ÈÏÁ ÇáÚáÇÌ | PATCH | /doctor/visits/{id}/start |
| ÅäåÇÁ ÇáÚáÇÌ | PATCH | /doctor/visits/{id}/complete |
| ÊÊÈÚ ÇáÒíÇÑÉ | GET | /doctor/visits/{id}/tracking |
| ÊÓÌíá ÚáÇãÇÊ ÍíæíÉ | POST | /doctor/visits/{id}/vitals |
| ÊŞÑíÑ ÇáÒíÇÑÉ | POST | /doctor/visits/{id}/report |
| ãÑÖÇí | GET | /doctor/patients |
| ÇáÈÍË Úä ãÑíÖ | GET | /doctor/patients/search?q={q} |
| ãáİ ãÑíÖ | GET | /doctor/patients/{id} |
| ÇáÌÏæá ÇáÒãäí | GET | /doctor/schedule |
| ÅÖÇİÉ æŞÊ | POST | /doctor/slots |
| ÍĞİ æŞÊ | DELETE | /doctor/slots/{id} |

---

## ??? åíßá ÇáÊØÈíŞ ÇáÊŞäí

lib/
??? core/
?   ??? service/
?   ?   ??? api_client.dart          <- ßá ÇáÜ API calls (Retrofit)
?   ?   ??? dio_factory.dart         <- ÅÚÏÇÏÇÊ Dio + Interceptors
?   ?   ??? fcm_service.dart         <- Firebase Notifications
?   ?   ??? location_service.dart    <- ÎÏãÉ ÇáãæŞÚ
?   ?   ??? social_auth_service.dart <- Google / Apple Sign-In
?   ??? constants/
?       ??? api_constants.dart       <- ÌãíÚ ãÓÇÑÇÊ ÇáÜ API
??? features/
?   ??? auth/                        <- ÊÓÌíá + ÏÎæá + OTP
?   ??? onboarding/                  <- ÔÇÔÇÊ ÇáÊÑÍíÈ
?   ??? notifications/               <- ÇáÅÔÚÇÑÇÊ
?   ??? nav_bar/                     <- ÔÑíØ ÇáÊäŞá
?   ??? main_patient/
?   ?   ??? home/                    <- ÇáÕİÍÉ ÇáÑÆíÓíÉ
?   ?   ??? booking_flow/            <- ãÑÇÍá ÇáÍÌÒ
?   ?   ??? bookings/                <- ÍÌæÒÇÊí
?   ?   ??? chat/                    <- ÇáãÍÇÏËÇÊ
?   ?   ??? family/                  <- ÃİÑÇÏ ÇáÚÇÆáÉ
?   ?   ??? allergies/               <- ÇáÍÓÇÓíÇÊ
?   ?   ??? settings/                <- ÇáÅÚÏÇÏÇÊ + Çáãáİ + ÇáŞíÇÓÇÊ + ÅáÎ
?   ??? main_doctor/
?       ??? home/                    <- áæÍÉ ÇáÏßÊæÑ + ÇáØáÈÇÊ + ÇáÒíÇÑÇÊ
?       ??? patients/                <- ãÑÖÇí
?       ??? schedule/                <- ÇáÌÏæá ÇáÒãäí
?       ??? profile/                 <- ãáİ ÇáÏßÊæÑ

---

## ?? ãáÇÍÙÇÊ ãåãÉ

- ÇáÊØÈíŞ íÏÚã 3 áÛÇÊ: ÇáÚÑÈíÉ | ÇáÅäÌáíÒíÉ | ÇáÚÈÑíÉ
- ßá ØáÈ API íÍÊÇÌ Åáì ÑãÒ ÇáãÕÇÏŞÉ: Authorization: Bearer {token}
- ÇáÜ FCM Token íõÑÓá ÚäÏ ÊÓÌíá ÇáÏÎæá Ãæ ÇáÊÓÌíá áÊİÚíá ÇáÅÔÚÇÑÇÊ ÇáİæÑíÉ
- ÇáÏİÚ íÊã ÚÈÑ Checkout API ÈÚÏ ÇßÊãÇá ÇáÒíÇÑÉ ãÚ ÊÍÏíÏ method (cash, card, etc.) æ amount

---

*Êã ÅäÔÇÁ åĞÇ ÇáÊæËíŞ ãä ãÕÇÏÑ ÇáßæÏ ÇáãÈÇÔÑÉ ááÊØÈíŞ — ÂÎÑ ÊÍÏíË: íæäíæ 2026*
