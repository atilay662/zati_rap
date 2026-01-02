@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Kalem CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCDS_ACITEM as select from zati_acitem
{   @UI.lineItem: [{ position:1 ,label:'Müşteri Id'}]
    key musteriid as Musteriid,
    @UI.lineItem: [{ position:2 ,label:'Ticket No'}]
    key ticketno as Ticketno,
    @UI.lineItem: [{ position:3 ,label:'Aktivite Id'}]
    aktiviteid as Aktiviteid,
    @UI.lineItem: [{ position:4 ,label:'Proje Türü'}]
    projeturu as Projeturu,
    @UI.lineItem: [{ position:5 ,label:'Lokasyon'}]
    lokasyon as Lokasyon,
    @UI.lineItem: [{ position:6 ,label:'Ortam'}]
    ortam as Ortam
}
