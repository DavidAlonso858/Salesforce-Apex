/**
 * @description       : Clase de test de TestClass
 * @author            : Cloud Coachers - OFR
 * @group             : 
 * @last modified on  : 22-09-2025
 * @last modified by  : Cloud Coachers - OFR
**/
@istest
private class TestClassTest {

    @istest static void testMiMetodo(){
        //GIVEN
        TestClass miclase = new TestClass();

        //WHEN
        miClase.miMetodo('Test2');

        //THAT
        Assert.areEqual(miclase.miVariablePublica,'Test2');
    }


    @istest static void testPropiedad(){
        //GIVEN
        TestClass miclase = new TestClass();

        //WHEN
        miClase.propiedadPublica = 'TestPropiedad';

        //THAT
        Assert.areEqual(miclase.propiedadPublica,'TESTPROPIEDAD','No se cumple la condicion');
    }
}