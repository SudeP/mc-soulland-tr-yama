import java.io.*;import java.util.*;import java.util.zip.*;
public class Yama{
 static String h12(String s)throws Exception{java.security.MessageDigest md=java.security.MessageDigest.getInstance("SHA-1");byte[] d=md.digest(s.getBytes("UTF-8"));StringBuilder b=new StringBuilder();for(int i=0;i<6;i++)b.append(String.format("%02x",d[i]));return b.toString();}
 // kullanim: Yama giris.jar cikis.jar harita.tsv   (harita: sinif_yolu<TAB>ingilizce<TAB>turkce)
 public static void main(String[] a)throws Exception{
  Map<String,Map<String,String>> map=new HashMap<>();
  for(String l:java.nio.file.Files.readAllLines(new File(a[2]).toPath())){String[] p=l.split("\t");if(p.length<3)continue;map.computeIfAbsent(p[0],k->new HashMap<>()).put(p[1].replace("\\n","\n"),p[2].replace("\\n","\n"));}
  int tot=0;
  try(ZipFile z=new ZipFile(a[0]);ZipOutputStream o=new ZipOutputStream(new FileOutputStream(a[1]))){
   for(Enumeration<? extends ZipEntry> en=z.entries();en.hasMoreElements();){ZipEntry e=en.nextElement();
    byte[] b;try(InputStream in=z.getInputStream(e)){b=in.readAllBytes();}
    Map<String,String> m=map.get(e.getName());
    if(m!=null){int[] c=new int[1];b=yamala(b,m,c);tot+=c[0];}
    ZipEntry ne=new ZipEntry(e.getName());ne.setTime(e.getTime());o.putNextEntry(ne);o.write(b);o.closeEntry();}}
  System.out.println("degisen sabit: "+tot);}
 static byte[] yamala(byte[] b,Map<String,String> m,int[] cnt)throws Exception{
  DataInputStream d=new DataInputStream(new ByteArrayInputStream(b));ByteArrayOutputStream bo=new ByteArrayOutputStream();DataOutputStream w=new DataOutputStream(bo);
  w.writeInt(d.readInt());w.writeShort(d.readUnsignedShort());w.writeShort(d.readUnsignedShort());int n=d.readUnsignedShort();w.writeShort(n);
  for(int i=1;i<n;i++){int t=d.readUnsignedByte();w.writeByte(t);
   switch(t){case 1:String s=d.readUTF();String r=m.get(s);if(r==null)r=m.get("#"+h12(s));if(r!=null){s=r;cnt[0]++;}w.writeUTF(s);break;
    case 3:case 4:case 9:case 10:case 11:case 12:case 17:case 18:w.writeInt(d.readInt());break;
    case 5:case 6:w.writeLong(d.readLong());i++;break;case 7:case 8:case 16:case 19:case 20:w.writeShort(d.readUnsignedShort());break;
    case 15:w.writeByte(d.readUnsignedByte());w.writeShort(d.readUnsignedShort());break;default:throw new IOException("tag"+t);}}
  w.write(d.readAllBytes());return bo.toByteArray();}}
