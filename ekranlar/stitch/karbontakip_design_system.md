---
name: "KarbonTakip Kurumsal Tasarım Sistemi"
description: "Anadolu Metal ve Kalıp Sanayi A.Ş. için ISO 14064 ve AB SKDM uyumlu Kurumsal Karbon Emisyonu Beyan ve Yönetim Platformu tasarım sistemi."
---

## Overview

KarbonTakip, sanayi kuruluşlarının karbon emisyonu envanterini, SKDM (CBAM) raporlamasını ve kurumsal doğrulama süreçlerini yöneten kurumsal bir web uygulamasıdır. Tasarım dili **Corporate / Modern** çizgisindedir: yüksek okunabilirlik, sade ve güven veren görsel hiyerarşi, açık gri zemin üzerinde net beyaz kartlar ve koyu petrol yeşili ile zümrüt tonlarının dengeli kullanımı.

Hedef kitle fabrika çevre mühendisleri, sürdürülebilirlik uzmanları, finans/ithalat-ihracat sorumluları ve sistem yöneticileridir. Arayüz gereksiz süslemelerden uzak, denetlenebilir, resmi ve hızlı taranabilir olmalıdır.

## Colors

Kullanıcının belirlediği kurumsal marka renkleri birebir korunur: koyu petrol yeşili (`petrol-green: "#0F4C5C"`), açık gri sayfa zemini (`slate-ground: "#F8FAFC"`) ve zümrüt vurgu (`emerald-accent: "#059669"`).

- **Petrol Yeşili (`primary` / `petrol-green`):** Birincil eylem düğmeleri, kurumsal marka kimliği ve odak halkaları için kullanılır.
- **Zümrüt (`secondary` / `emerald-accent`):** Doğrulama rozetleri, uyumluluk göstergeleri ve ikincil vurgular için kullanılır.
- **Açık Gri Zemin (`surface` / `slate-ground`):** Sayfa arka planı olarak beyaz kartları öne çıkarır.

```yaml
colors:
  petrol-green: "#0F4C5C"
  slate-ground: "#F8FAFC"
  emerald-accent: "#059669"
  emerald-teal: "#0F766E"
  primary-10: "#001F28"
  primary-20: "#003542"
  primary-30: "#114D5D"
  primary-90: "#B6EBFE"
  primary-95: "#DCF5FF"
  secondary-40: "#006C4A"
  secondary-95: "#BEFFDC"
  neutral-10: "#0B1C30"
  neutral-30: "#38485D"
  neutral-50: "#68788F"
  neutral-variant-90: "#DCE4E7"
  light:
    primary: "#0F4C5C"
    on-primary: "#FFFFFF"
    primary-container: "#DCF5FF"
    on-primary-container: "#001F28"
    secondary: "#006C4A"
    on-secondary: "#FFFFFF"
    secondary-container: "#BEFFDC"
    on-secondary-container: "#002114"
    surface: "#F8FAFC"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F1F5F9"
    surface-container: "#E2E8F0"
    on-surface: "#0B1C30"
    on-surface-variant: "#38485D"
    outline: "#68788F"
    outline-variant: "#DCE4E7"
    warning: "#B45309"
    on-warning: "#FFFFFF"
    warning-container: "#FEF3C7"
    on-warning-container: "#78350F"
    error: "#BA1A1A"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#410002"
```

## Typography

Başlıklarda geometrik ve net **Albert Sans**, gövde ve form metinlerinde yüksek okunabilirlik sunan **Commissioner**, teknik kodlar ve doğrulama ifadelerinde ise **Spline Sans Mono** kullanılır. Tüm rakamlar, tarih ve emisyon değerleri `tabular-nums` ile hizalanır.

```yaml
typography:
  display-lg:
    fontFamily: "Albert Sans"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 44px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Albert Sans"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Albert Sans"
    fontSize: 24px
    fontWeight: 600
    lineHeight: 32px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Albert Sans"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.1px
  title-md:
    fontFamily: "Albert Sans"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Commissioner"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Commissioner"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Commissioner"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Commissioner"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: "Commissioner"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.2px
  mono-sm:
    fontFamily: "Spline Sans Mono"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
```

## Layout & Spacing

Masaüstü web uygulaması 1280px genişlik ve üzeri için optimize edilmiştir. Kimlik doğrulama ekranları (Ekran E-01) dikey ve yatay olarak ortalanmış, maksimum 440px–460px genişliğinde tekil bir beyaz kart düzeni kullanır. Boşluk ölçeği 4px temel adımının katları üzerine kuruludur.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 48px
  page-margin: 32px
```

## Elevation & Depth

Yüzey hiyerarşisi **Low-contrast outlines** ve çok hafif **Ambient shadows** birleşimiyle sağlanır. Açık gri zemin (`#F8FAFC`) üzerindeki beyaz giriş kartı (`#FFFFFF`), 1px `outline-variant` kenarlık ve yumuşak, düşük opaklıklı bir gölge ile zeminden ayrışır. Ağır gölgeler veya cam efekti (`backdrop-blur`) kullanılmaz.

## Shapes

Kurumsal ve düzenli bir görünüm için orta düzeyde yuvarlatılmış köşeler tercih edilir. Form alanları ve düğmeler `8px` (`DEFAULT`), ana kartlar `12px` (`md`) veya `16px` (`lg`) köşe yarıçapına sahiptir.

```yaml
rounded:
  sm: 4px
  DEFAULT: 8px
  md: 12px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Hareketler hızlı, ölçülü ve dikkat dağıtmayan niteliktedir. Düğme ve giriş kutusu odak geçişleri 150ms içinde tamamlanır; süsleme amaçlı sürekli animasyonlar kullanılmaz.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 220ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
```

## Voice & Content Strategy

- **Ton:** Resmi, açık, teknik olarak doğru ve yönlendirici.
- **Büyük/Küçük Harf:** Tüm başlıklar, etiketler ve düğmeler Türkçe kurallarına uygun tümce düzeni veya başlık düzeniyle yazılır.
- **Eylem Etiketleri:** Net eylem fiilleri kullanılır ("Giriş Yap", "Şifremi Unuttum").
- **Terminoloji:** Sistem adı daima `KarbonTakip`, kurum adı `Anadolu Metal ve Kalıp Sanayi A.Ş.`, teknik alan adları ve kurallar (`eposta`, `aktif_mi = 0`, `ISO 14064`, `AB SKDM`) kullanıcının belirttiği biçimde korunur.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Checkbox** → `@components/checkbox.html` — `checkbox-standard`, `checkbox-group`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
