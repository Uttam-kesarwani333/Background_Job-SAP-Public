
@EndUserText.label: 'Country Value Help CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true

define view entity ZI_Country_VH as select from ztab_country
{
 @Search.defaultSearchElement : true
    key country as Country,
     @Search.defaultSearchElement : true
    countryname as Countryname
}

