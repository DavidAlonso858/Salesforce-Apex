/**
 * @description       : Primera clase
 * @author            : Cloud Coachers - OFR
 * @group             : 
 * @last modified on  : 22-09-2025
 * @last modified by  : Cloud Coachers - OFR
**/
public with sharing class TestClass {

    public String miVariablePublica = 'Mi variable';
    @testVisible private String miVariablePrivada;
    public static final String CONSTANTE = 'Mi Constante';
    public static String miVariableStatica = 'Mi variable statica';

    public String propiedadPublica{
        get{
            return miVariablePrivada.toUpperCase();
        }
        set{
            miVariablePrivada = value;
        }
    }

    //Variables bloque 2
    private Boolean variableAlFinal= true;

    public TestClass() {
        System.debug('Variable privada: ' + miVariablePrivada);
    }


    public void miMetodo(String miVariablePublica2){
       miVariablePublica = miVariablePublica2; 
    }
}