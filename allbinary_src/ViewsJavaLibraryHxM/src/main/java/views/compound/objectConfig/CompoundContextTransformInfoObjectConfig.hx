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
package views.compound.objectConfig;

import jre.io.ByteArrayInputStream;
import jre.io.InputStream;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tree.dom.document.DocumentToNode;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.regex.replace.Replace;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.TransformFactory;
import org.allbinary.logic.visual.transform.TransformInterface;
import org.allbinary.logic.visual.transform.info.RootTransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoDomNode;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig;
import org.allbinary.string.CommonSeps;
import org.w3c.dom.Document;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CompoundContextTransformInfoObjectConfig extends GenericStoreTransformInfoObjectConfig {
    public var logUtil_CompoundContextTransformInfoObjectConfig : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CompoundContextTransformInfoObjectConfig);
        if (args.length == 2) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            super(abeClientInformation, transformInfoInterface);
        this.logUtil_CompoundContextTransformInfoObjectConfig = LogUtil.getInstance();
            this._newCompoundContextTransformInfoObjectConfig0(abeClientInformation, transformInfoInterface);
        }
        else if (args.length == 3) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            final document : Document = args[2];
            super(abeClientInformation, transformInfoInterface, document);
        this.logUtil_CompoundContextTransformInfoObjectConfig = LogUtil.getInstance();
            this._newCompoundContextTransformInfoObjectConfig1(abeClientInformation, transformInfoInterface, document);
        }
        else if (args.length == 4) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            final name : String = args[2];
            final type : String = args[3];
            super(abeClientInformation, transformInfoInterface, name, type);
        this.logUtil_CompoundContextTransformInfoObjectConfig = LogUtil.getInstance();
            this._newCompoundContextTransformInfoObjectConfig2(abeClientInformation, transformInfoInterface, name, type);
        }
    }

    private function _newCompoundContextTransformInfoObjectConfig0(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : Void {
    }

    private function _newCompoundContextTransformInfoObjectConfig1(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, document : Document) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    private function _newCompoundContextTransformInfoObjectConfig2(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, name : String, type : String) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    // throws Exception
    public function get() : String {
        var storeName : String = this.getTransformInfoInterface().getStoreName();
        var httpTransformInfoInterface : TransformInfoHttpInterface = (cast this.getTransformInfoInterface() : TransformInfoHttpInterface);
        var templateNameOverride : String = StringUtil.getInstance().getNonNull((cast httpTransformInfoInterface.getPropertiesHashMap().get(TransformInfoData.getInstance().PARTIAL) : String));
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(storeName);
        stringBuffer.append(templateNameOverride);
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(RootTransformInfoData.NAME);
        var rootComponentInterface : TransformInterface = TransformFactory.getInstance().getInstanceFor(abeClientInformation, Std.string(stringBuffer), this.getTransformInfoInterface());
        var viewVector : BasicArrayList = this.getTransformDomNodes();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_CompoundContextTransformInfoObjectConfig.putF("Root View Called with: " + viewVector.size(), this, "get(transformInfoInterface)");
        }
        var rootView : String = rootComponentInterface.view();
        final startXMLHeader : String = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[";
        final endXMLHeader : String = "]]></xsl:text>";
        final size : Int = viewVector.size();
        for (index in 0...size) {
            var objectConfigTransformInfoDomNode : TransformInfoDomNode = (cast viewVector.get(index) : TransformInfoDomNode);
            var templateKey : String = objectConfigTransformInfoDomNode.getReplaceKey();
            var componentInterface : TransformInterface = TransformFactory.getInstance().getInstanceFor(abeClientInformation, objectConfigTransformInfoDomNode.getTransformInfoInterface().getName(), this.getTransformInfoInterface());
            var replacementViewString : String = componentInterface.view();
            replacementViewString = DocumentToNode.convertDocumentToNodeString(replacementViewString);
            stringBuffer.delete(0, stringBuffer.length());
            stringBuffer.append(startXMLHeader);
            stringBuffer.append(replacementViewString);
            stringBuffer.append(endXMLHeader);
            var templateValue : String = Std.string(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                stringBuffer.delete(0, stringBuffer.length());
                stringBuffer.append("Replacing: ");
                stringBuffer.append(templateKey);
                stringBuffer.append(" with ");
                stringBuffer.append(templateValue);
                this.logUtil_CompoundContextTransformInfoObjectConfig.putF(Std.string(stringBuffer), this, "get()");
            }
            var replace : Replace = new Replace(templateKey, templateValue);
            rootView = replace.all(rootView);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_CompoundContextTransformInfoObjectConfig.putF("End: Result of a compound view: " + rootView, this, "get()");
        }
        return rootView;
    }

    // throws Exception
    public function createInputStream() : InputStream {
        var completeTemplateViewBytes : haxe.ds.Vector<Int> = jre.lang.JavaString.bytesOf(this.get());
        var bais : ByteArrayInputStream = new ByteArrayInputStream(completeTemplateViewBytes);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_CompoundContextTransformInfoObjectConfig.putF("Template: " + jre.lang.JavaString.fromBytes(completeTemplateViewBytes), this, "createInputStream()");
        }
        return bais;
    }

}

