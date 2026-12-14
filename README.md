# Prodavnica nakita

Mobilna aplikacija za prodaju nakita (prstenje, ogrlice, narukvice, minđuše), urađena u Flutter-u
za predmet Mobilne informacione tehnologije, FTN Novi Sad.

Autor: Ivana Nešković, IT 18/2024

## Funkcionalnosti

**Gost**
- pregled ponude, banera i kategorija
- pretraga po nazivu i filtriranje po kategoriji
- detalji proizvoda i nedavno pregledani proizvodi

**Registrovani korisnik**
- registracija (sa profilnom slikom), prijava, zaboravljena lozinka
- lista želja
- korpa (promena količine, ukupna cena) i slanje porudžbine
- pregled svojih porudžbina i njihovog statusa

**Administrator**
- dodavanje, izmena i brisanje proizvoda
- pregled svih porudžbina i promena statusa

## Nalozi za probu

| Uloga | Email | Lozinka |
|---|---|---|
| Korisnik | ivana@nakit.rs | Nakit123! |
| Administrator | admin@nakit.rs | Admin123! |

Trenutno je urađen samo frontend: podaci se čuvaju u memoriji aplikacije
i vraćaju se na početne posle ponovnog pokretanja. Povezivanje sa Firebase-om je sledeći korak.

## Pokretanje

```
flutter pub get
flutter run
```

## Korišćeni paketi

provider, card_swiper, fancy_shimmer_image, google_fonts, uuid, image_picker

## Slike

Logo, baneri, ikonice kategorija i ostale ikonice u folderu `assets/` napravljeni su za ovaj projekat.

Fotografije proizvoda preuzete su sa [Wikimedia Commons](https://commons.wikimedia.org).
Autor i licenca (Creative Commons) svake fotografije navedeni su na njenoj stranici:

- [Diamond engagement ring in a twist design](https://commons.wikimedia.org/wiki/File:Diamond_engagement_ring_in_a_twist_design.jpg)
- [White pearl necklace](https://commons.wikimedia.org/wiki/File:White_pearl_necklace.jpg)
- [Peacock ruby stud earrings - lumibella](https://commons.wikimedia.org/wiki/File:Peacock_ruby_stud_earrings_-_lumibella.jpg)
- [Charm Bracelet made by SF Bay Area Silver Clay Group](https://commons.wikimedia.org/wiki/File:Charm_Bracelet_made_by_SF_Bay_Area_Silver_Clay_Group.jpg)
- [Engagement ring 18K yellow gold with yellow sapphire and diamonds](https://commons.wikimedia.org/wiki/File:Engagement_ring_18K_yellow_gold_with_yellow_sapphire_and_diamonds.jpg)
- [Silver crown stud earrings and strawberries by ASQ](https://commons.wikimedia.org/wiki/File:Silver_crown_stud_earrings_and_strawberries_by_ASQ.jpg)
- [Silver necklace with a Chai Hamsa pendant, March 2024 15](https://commons.wikimedia.org/wiki/File:Silver_necklace_with_a_Chai_Hamsa_pendant,_March_2024_15.jpg)
- [Gold charm bracelet](https://commons.wikimedia.org/wiki/File:Gold_charm_bracelet.JPG)
- [Starlight - white gold ring with diamonds](https://commons.wikimedia.org/wiki/File:Starlight_-_white_gold_ring_with_diamonds.jpg)
- [Stud earring flower](https://commons.wikimedia.org/wiki/File:Stud_earring_flower.JPG)
- [Earrings 1](https://commons.wikimedia.org/wiki/File:Earrings_1.JPG)
- [Long pearl necklace with cultured baroque saltwater pearls 1](https://commons.wikimedia.org/wiki/File:Long_pearl_necklace_with_cultured_baroque_saltwater_pearls_1.jpg)
- [European - Bangle Bracelet - Walters 572143](https://commons.wikimedia.org/wiki/File:European_-_Bangle_Bracelet_-_Walters_572143.jpg)
- [Ad Astra - gold ring with diamonds](https://commons.wikimedia.org/wiki/File:Ad_Astra_-_gold_ring_with_diamonds.jpg)
- [Moroccan Berber jewellery, silver and amber](https://commons.wikimedia.org/wiki/File:Moroccan_Berber_jewellery,_silver_and_amber.jpg)
