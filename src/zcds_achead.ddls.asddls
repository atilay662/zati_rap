@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Başlık CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@UI.headerInfo: {
        typeName: 'Müşteri Bilgileri',
        typeNamePlural: 'Müşteri Bilgileri' }

define view entity ZCDS_ACHEAD
  as select from zati_achead
  association [1..*] to ZCDS_ACITEM on $projection.Musteriid = ZCDS_ACITEM.Musteriid
{
      @UI.facet: [{ id:'HeaderAct',
          purpose: #STANDARD,
          position: 1,
          label: 'Müşteri Bilgileri',
          type: #IDENTIFICATION_REFERENCE
      },
      { id:'ItemAct',
          purpose: #STANDARD,
          position: 2,
          label: 'Aktivite Girişleri',
          type: #LINEITEM_REFERENCE,
          targetElement: 'ZCDS_ACITEM'
      }]
      @UI.lineItem: [{ position:1 ,label:'Müşteri Id'}]
      @UI.identification: [{ position: 1,label: 'Müşteri Id' }]
  key musteriid    as Musteriid,
      @UI.lineItem: [{ position:2, label:'Müşteri'}]
      @UI.identification: [{ position: 2 ,label: 'Müşteri'}]
      musteri      as Musteri,
      @UI.lineItem: [{ position:3,label:'Şehir'}]
      @UI.identification: [{ position: 3,label: 'Şehir' }]
      sehir        as Sehir,
      @UI.lineItem: [{ position:4,label:'Adres'}]
      @UI.identification: [{ position: 4,label: 'Adres' }]
      adres        as Adres,
      @UI.lineItem: [{ position:5,label:'Sorumlu'}]
      @UI.identification: [{ position: 5,label: 'Sorumlu' }]
      sorumlu      as Sorumlu,
      @UI.lineItem: [{ position:6,label:'Sozlesme'}]
      @UI.identification: [{ position: 6,label: 'Sozlesme' }]
      sozlesme     as Sozlesme,
      @UI.lineItem: [{ position:7,label:'Ticket Sayısı'}]
      @UI.identification: [{ position: 7,label: 'Ticketsayisi' }]
      ticketsayisi as Ticketsayisi,
      @UI.lineItem: [{ position:8,label:'Toplam Saat'}]
      @UI.identification: [{ position: 8,label: 'Toplamsaat' }]
      toplamsaat   as Toplamsaat,
      ZCDS_ACITEM
}
