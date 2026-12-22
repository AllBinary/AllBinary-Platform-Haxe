/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.logic.visual.transform;

import jre.io.ByteArrayInputStream;
import jre.io.ByteArrayOutputStream;
import jre.io.InputStream;
//import javax.xml.transform.URIResolver;
import org.allbinary.data.tree.dom.BasicUriResolver;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.crypt.jcehelper.AbCrypt;
import org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory;
import org.allbinary.logic.io.AbFileInputStream;
import org.allbinary.logic.io.StreamUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.io.path.PathUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.AbKeys;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class BasicTransformer extends AbTransformer {
    public final logUtil_BasicTransformer : LogUtil;
    private final streamUtil : StreamUtil;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_BasicTransformer = LogUtil.getInstance();
        this.streamUtil = StreamUtil.getInstance();
        this.abeClientInformation = abeClientInformation;
        this.setTemplateAsInputStream();
    }

    // throws Exception
    private function setEncryptedTemplateFileAsInputStream(file : AbFile) : Void {
        var outputStream : ByteArrayOutputStream = null;
        var inputStream : AbFileInputStream = null;
        var jfin_N66628 : Int = 0; var jfinExc_N66628 : Dynamic = null;
        do {
            try {
            try {
            outputStream = new ByteArrayOutputStream();
            inputStream = AbFileInputStream.createFromAbFile(file);
            outputStream = (cast this.streamUtil.get(inputStream, outputStream, haxe.ds.Vector.fromArrayCopy([for (index in 0...16384) 0])) : ByteArrayOutputStream);
            final abCrypt : AbCrypt = new AbCrypt(KeySpecFactory.DESEDE, AbKeys.getInstance().getKey(this.abeClientInformation, file.getAbsolutePath()));
            final decrypted : haxe.ds.Vector<Int> = abCrypt.decrypt(outputStream.toByteArray());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil_BasicTransformer.putF("Decrypted Template: \n" + jre.lang.JavaString.fromBytes(decrypted), this, "setEncryptedTemplateFileAsInputStream(file)");
            }
            this.setInputStream((cast new ByteArrayInputStream(decrypted) : InputStream));
            this.setURIResolver((cast new BasicUriResolver(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION) : URIResolver));
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Failed to get Encrypted File: ");
                stringBuffer.append(file.getPath());
                stringBuffer.append(" \nName:");
                stringBuffer.append(file.getName());
                this.logUtil_BasicTransformer.put(Std.string(stringBuffer), this, "setEncryptedTemplateFileAsInputStream()", e);
            }
            throw e;
        }
            } catch (jfinx_N66628 : Dynamic) { jfin_N66628 = 1; jfinExc_N66628 = jfinx_N66628; }
        } while (false);
        {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
        }
        if (jfin_N66628 == 1) throw jfinExc_N66628;
    }

    // throws Exception
    private function setEncryptedTemplateAsInputStream() : Void {
        var outputStream : ByteArrayOutputStream = null;
        var inputStream : ByteArrayInputStream = null;
        var jfin_N67771 : Int = 0; var jfinExc_N67771 : Dynamic = null;
        do {
            try {
            try {
            outputStream = new ByteArrayOutputStream();
            inputStream = new ByteArrayInputStream(jre.lang.JavaString.bytesOf(this.getTransformInfoInterface().getTemplate()));
            outputStream = (cast this.streamUtil.get(inputStream, outputStream, haxe.ds.Vector.fromArrayCopy([for (index in 0...16384) 0])) : ByteArrayOutputStream);
            final abCrypt : AbCrypt = new AbCrypt(KeySpecFactory.DESEDE, AbKeys.getInstance().getKey(this.abeClientInformation, this.getTransformInfoInterface().getName()));
            final decrypted : haxe.ds.Vector<Int> = abCrypt.decrypt(outputStream.toByteArray());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil_BasicTransformer.putF("Decrypted Template: \n" + Std.string(decrypted), this, "setEncryptedTemplateAsInputStream()");
            }
            this.setInputStream((cast new ByteArrayInputStream(decrypted) : InputStream));
            this.setURIResolver((cast new BasicUriResolver(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION) : URIResolver));
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil_BasicTransformer.put("Failed to set with template: " + this.getTransformInfoInterface().getTemplateFilePath(), this, "setEncryptedTemplateFileAsInputStream()", e);
            }
            throw e;
        }
            } catch (jfinx_N67771 : Dynamic) { jfin_N67771 = 1; jfinExc_N67771 = jfinx_N67771; }
        } while (false);
        {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
        }
        if (jfin_N67771 == 1) throw jfinExc_N67771;
    }

    // throws Exception
    private function setTemplateAsInputStream() : Void {
        var inputStream : AbFileInputStream = null;
        var outputStream : ByteArrayOutputStream = null;
        var jfin_N68735 : Int = 0; var jfinExc_N68735 : Dynamic = null;
        do {
            try {
            try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil_BasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
            }
            final transformInfoTemplateData : TransformInfoTemplateData = TransformInfoTemplateData.getInstance();
            final pathUtil : PathUtil = PathUtil.getInstance();
            if (this.getTransformInfoInterface().getTemplateFilePath() != null) {
                final extension : String = pathUtil.getExtensionWithAbPath(this.getTransformInfoInterface().getTemplateFilePath());
                final filePath : String = pathUtil.getWithoutExtensionWithAbPath(this.getTransformInfoInterface().getTemplateFilePath());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                    this.logUtil_BasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
                }
                if (Reflect.compare(extension, transformInfoTemplateData.UNCRYPTED_EXTENSION) == 0) {
                    var stringBuffer : StringMaker = new StringMaker();
                    stringBuffer.append(filePath);
                    stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP);
                    stringBuffer.append(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    final encFile : AbFile = AbFile.createAbFile(Std.string(stringBuffer));
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                        this.logUtil_BasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
                    }
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                        stringBuffer = new StringMaker();
                        stringBuffer.append("Encrypted Template File isFile=");
                        stringBuffer.appendboolean(encFile.isFile());
                        stringBuffer.append("\nEncTemplateFilePath: ");
                        stringBuffer.append(encFile.getPath());
                        this.logUtil_BasicTransformer.putF(Std.string(stringBuffer), this, "setTemplateAsInputStream()");
                    }
                    if (encFile.isFile()) {
                        this.setEncryptedTemplateFileAsInputStream(encFile);
                        { jfin_N68735 = 2; break; }
                    } else {
                        final file : AbFile = AbFile.createAbFileFromAbPath(this.getTransformInfoInterface().getTemplateFilePath());
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                            this.logUtil_BasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
                        }
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                            this.logUtil_BasicTransformer.putF("Template File isFile=" + file.isFile(), this, "setTemplateAsInputStream()");
                        }
                        if (file.isFile()) {
                            inputStream = AbFileInputStream.createFromAbFile(file);
                            outputStream = new ByteArrayOutputStream();
                            outputStream = (cast this.streamUtil.get(inputStream, outputStream, haxe.ds.Vector.fromArrayCopy([for (index in 0...16384) 0])) : ByteArrayOutputStream);
                            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                                this.logUtil_BasicTransformer.putF("Template: " + outputStream.toString(), this, "getTemplateAsInputStream()");
                            }
                            this.setInputStream((cast new ByteArrayInputStream(outputStream.toByteArray()) : InputStream));
                            this.setURIResolver((cast new BasicUriResolver(transformInfoTemplateData.UNCRYPTED_EXTENSION) : URIResolver));
                            { jfin_N68735 = 2; break; }
                        }
                    }
                } else if (Reflect.compare(extension, transformInfoTemplateData.ENCRYPTED_EXTENSION) == 0) {
                    final stringBuffer : StringMaker = new StringMaker();
                    stringBuffer.append(filePath);
                    stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP);
                    stringBuffer.append(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    final file : AbFile = AbFile.createAbFile(Std.string(stringBuffer));
                    if (file.isFile()) {
                        this.setEncryptedTemplateFileAsInputStream(file);
                    }
                } else {
                    throw new jre.lang.JavaException("View Template File Type Is Not Recognized: " + this.getTransformInfoInterface().getTemplateFilePath());
                }
            } else {
                this.setEncryptedTemplateAsInputStream();
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil_BasicTransformer.put("Failed to get Template Data", this, "setTemplateAsInputStream()", e);
            }
            throw e;
        }
            } catch (jfinx_N68735 : Dynamic) { jfin_N68735 = 1; jfinExc_N68735 = jfinx_N68735; }
        } while (false);
        {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
        }
        if (jfin_N68735 == 1) throw jfinExc_N68735;
        if (jfin_N68735 == 2) return;
        throw new jre.lang.JavaException("Error setTemplateAsInputStream()");
    }

}

