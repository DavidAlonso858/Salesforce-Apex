public class ContactAndLeadSearch {

    /**
     * Usa SOSL para buscar registros Contact y Lead cuyos campos 
     * FirstName o LastName coincidan con el parámetro de búsqueda.
     * @param searchString La cadena a buscar.
     * @return Una lista de listas de sObject que contiene [Contactos, Candidatos].
     */
    public static List<List<sObject>> searchContactsAndLeads(String searchString) {
        
        // 1. Prepara la cadena de búsqueda para SOSL
        // SOSL requiere que la cadena de búsqueda esté envuelta en llaves
        // y generalmente se agrega un comodín (%) para buscar coincidencias parciales.
        String soslSearchString = '%' + searchString + '%';

        // 2. Ejecuta la consulta SOSL
        // FIND :soslSearchString -> Busca la cadena preparada
        // IN NAME FIELDS -> Busca solo en los campos de nombre (FirstName, LastName, Name)
        // RETURNING Contact(FirstName, LastName), Lead(FirstName, LastName) -> Especifica los objetos y campos a devolver.
        List<List<sObject>> searchResults = [
            FIND :soslSearchString 
            IN NAME FIELDS 
            RETURNING Contact(FirstName, LastName), 
                      Lead(FirstName, LastName)
        ];
        
        return searchResults;
    }
}