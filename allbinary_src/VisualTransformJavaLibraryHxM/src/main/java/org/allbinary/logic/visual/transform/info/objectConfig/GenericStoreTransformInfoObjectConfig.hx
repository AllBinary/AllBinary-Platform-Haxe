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
package org.allbinary.logic.visual.transform.info.objectConfig;

import jre.util.HashMap;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.regex.replace.Replace;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.RootTransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoHttp;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.template.TransformTemplateFactory;
import org.allbinary.logic.visual.transform.template.TransformTemplateInterface;
import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil;
import org.allbinary.string.CommonSeps;
import org.w3c.dom.Document;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class GenericStoreTransformInfoObjectConfig extends TransformInfoObjectConfig {
    public var logUtil_GenericStoreTransformInfoObjectConfig : LogUtil;
    public var abeClientInformation : AbeClientInformationInterface;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GenericStoreTransformInfoObjectConfig);
        if (args.length == 2) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            super(transformInfoInterface);
        this.logUtil_GenericStoreTransformInfoObjectConfig = LogUtil.getInstance();
            this._newGenericStoreTransformInfoObjectConfig0(abeClientInformation, transformInfoInterface);
        }
        else if (args.length == 3) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            final document : Document = args[2];
            super(transformInfoInterface, document);
        this.logUtil_GenericStoreTransformInfoObjectConfig = LogUtil.getInstance();
            this._newGenericStoreTransformInfoObjectConfig1(abeClientInformation, transformInfoInterface, document);
        }
        else if (args.length == 4) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            final name : String = args[2];
            final type : String = args[3];
            super(transformInfoInterface, name, type);
        this.logUtil_GenericStoreTransformInfoObjectConfig = LogUtil.getInstance();
            this._newGenericStoreTransformInfoObjectConfig2(abeClientInformation, transformInfoInterface, name, type);
        }
    }

    private function _newGenericStoreTransformInfoObjectConfig0(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : Void {
        this.abeClientInformation = abeClientInformation;
    }

    private function _newGenericStoreTransformInfoObjectConfig1(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, document : Document) : Void {
        this.abeClientInformation = abeClientInformation;
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    private function _newGenericStoreTransformInfoObjectConfig2(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, name : String, type : String) : Void {
        this.abeClientInformation = abeClientInformation;
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    public function generate(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.generate_Document(args[0]);
        }
        if (args.length == 2) {
            return this.generate_String_HashMap(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: generate");
    }

    // throws Exception
    public function generate_Document(objectConfigDocument : Document) : Document {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("TransformInfo: ");
            if (this.getTransformInfoInterface() != null) {
                stringBuffer.append(this.getTransformInfoInterface().getName());
            } else {
                stringBuffer.append("No Owner!?#@");
            }
            this.logUtil_GenericStoreTransformInfoObjectConfig.putF(Std.string(stringBuffer), this, "generate()");
        }
        final transformInfoHttpStoreInterface : TransformInfoHttp = (cast this.getTransformInfoInterface() : TransformInfoHttp);
        final objectConfigDocumentString : String = XmlDocumentHelper.toString(objectConfigDocument);
        final replaceHashMap : HashMap<Dynamic, Dynamic> = this.createReplaceHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString);
        return this.generate_String_HashMap(objectConfigDocumentString, replaceHashMap);
    }

    // throws Exception
    private function createReplaceHashMap(transformInfoHttpStoreInterface : TransformInfoHttp, objectConfigDocumentString : String) : HashMap<Dynamic, Dynamic> {
        var storeName : String = transformInfoHttpStoreInterface.getStoreName();
        final hashMap : HashMap<Dynamic, Dynamic> = this.createHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString);
        final transformInfoObjectConfigData : TransformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance();
        hashMap.put(transformInfoObjectConfigData.VARKEY + StoreFrontData.getInstance().NAME, storeName);
        final pageName : String = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), storeName);
        hashMap.put(transformInfoObjectConfigData.VARKEY + TransformInfoData.getInstance().PARTIAL, pageName);
        return hashMap;
    }

    // throws Exception
    private function createHashMap(transformInfoHttpStoreInterface : TransformInfoHttp, objectConfigDocumentString : String) : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        var storeName : String = transformInfoHttpStoreInterface.getStoreName();
        var propertiesHashMap : HashMap<Dynamic, Dynamic> = transformInfoHttpStoreInterface.getPropertiesHashMap();
        var templateNameOverride : String = StringUtil.getInstance().getNonNull((cast propertiesHashMap.get(TransformInfoData.getInstance().PARTIAL) : String));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_GenericStoreTransformInfoObjectConfig.putF("TemplateNameOverride: " + templateNameOverride, this, "generate()");
        }
        var templateNameStringBuffer : StringMaker = new StringMaker();
        templateNameStringBuffer.append(storeName);
        templateNameStringBuffer.append(templateNameOverride);
        templateNameStringBuffer.append(CommonSeps.getInstance().SPACE);
        templateNameStringBuffer.append(RootTransformInfoData.NAME);
        var templateNameKey : String = TransformInfoObjectConfigData.getInstance().VARKEY + TransformInfoData.getInstance().OWNER;
        if (objectConfigDocumentString.indexOf(templateNameKey) != -1) {
            var templateInterface : TransformTemplateInterface = TransformTemplateFactory.getInstance().getInstanceFor(this.abeClientInformation, Std.string(templateNameStringBuffer), transformInfoHttpStoreInterface.getPropertiesHashMap(), transformInfoHttpStoreInterface.getPageContext());
            var selectedTemplate : String = templateInterface.getName();
            hashMap.put(templateNameKey, selectedTemplate);
        }
        return hashMap;
    }

    // throws Exception
    private function generate_String_HashMap(objectConfigDocumentString : String, hashMap : HashMap<Dynamic, Dynamic>) : Document {
        var replace : Replace = new Replace(hashMap);
        var newObjectConfigDocument : Document = DomDocumentHelper.create(replace.all(objectConfigDocumentString));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_GenericStoreTransformInfoObjectConfig.putF("Final ObjectConfig: " + XmlDocumentHelper.toString(newObjectConfigDocument), this, "generate()");
        }
        return newObjectConfigDocument;
    }

}

