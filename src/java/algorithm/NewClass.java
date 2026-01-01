package algorithm;



import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;
import sun.misc.BASE64Decoder;
import sun.misc.BASE64Encoder;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author ISI-7
 */
public class NewClass {
 
     public static void main(String[] args) throws Exception {
      
    }
 
   public static String encrypt(String daa) throws Exception {
        byte[] keyData = ("ISI"+"password").getBytes();
        SecretKeySpec secretKeySpec = new SecretKeySpec(keyData, "Blowfish");
        Cipher cipher = Cipher.getInstance("Blowfish");
        cipher.init(Cipher.ENCRYPT_MODE, secretKeySpec);
        byte[] hasil = cipher.doFinal(daa.getBytes());
        System.out.println(new BASE64Encoder().encode(hasil));
        return new BASE64Encoder().encode(hasil);
    }
     
    public static String decrypt(String string) throws Exception {
        byte[] keyData = ("ISI"+"password").getBytes();
        SecretKeySpec secretKeySpec = new SecretKeySpec(keyData, "Blowfish");
        Cipher cipher = Cipher.getInstance("Blowfish");
        cipher.init(Cipher.DECRYPT_MODE, secretKeySpec);
        byte[] hasil = cipher.doFinal(new BASE64Decoder().decodeBuffer(string));
        System.out.println(new String(hasil));
         return new String(hasil);
    }
}
