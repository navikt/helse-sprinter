#import "/templates/felles/utils.typ": iso_to_nor_datetime, insert_space_at
#import "/templates/felles/layout.typ": layout

// Leser data fra JSON-fil
#let data = json("/data/sporhund/purring_til_behandler.json")

// --- Bruk layout ---

#show: layout.with(
  title: "purring"
)

// --- Personinfo ---

#block(breakable: true)[
#grid(
  columns: (1fr),
  column-gutter: 4mm,
  row-gutter: 8mm,
  [
    == Vår referanse
    #data.conversationRef
  ],
  [
    === Fra
    Nav arbeid og ytelser sykepenger
  ],
  [
    === Til
    #data.til.navn, #data.til.kontor.navn \
    #data.til.kontor.adresse.gate, #data.til.kontor.adresse.postnummer #data.til.kontor.adresse.poststed \
  ],
  [
    === Dato og klokkeslett
    #iso_to_nor_datetime(data.tidspunkt)
  ],
  [
    === Gjelder person
    #text[#data.gjelder.navn, #insert_space_at(data.gjelder.fødselsnummer, 6)]
  ],
  [
    === Fagområde
    #data.fagområde
  ],
  [
    === Melding
    #data.melding
  ]
)
] // end personinfo block
