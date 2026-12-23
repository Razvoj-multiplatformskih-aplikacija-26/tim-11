/// Zaglavlje u kome klijent šalje ključ operacije.
const zaglavljeKljucaOperacije = 'Idempotency-Key';

/// Zaglavlje kojim server javlja da je odgovor ponovljen iz sačuvanog.
const zaglavljePonovljenogOdgovora = 'Idempotent-Replayed';

/// Ključ je već upotrebljen za zahtev sa drugim telom (422).
const kodKljucIskoriscen = 'kljuc_iskoriscen';

/// Zahtev sa ovim ključem se još izvršava (409).
const kodKljucUUpotrebi = 'kljuc_u_upotrebi';

/// Ključ je prazan ili predugačak (400).
const kodNeispravanKljuc = 'neispravan_kljuc';
