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
package views.business.context.modules.storefront.customizer.template.objectConfig;

import jre.util.HashMap;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.regex.replace.Replace;
import org.allbinary.logic.visual.transform.info.TransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig;
import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData;
import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil;
import org.w3c.dom.Document;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class NoTemplateTransformInfoObjectConfig extends TransformInfoObjectConfig {
    public var logUtil_NoTemplateTransformInfoObjectConfig : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(NoTemplateTransformInfoObjectConfig);
        if (args.length == 1) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            super(transformInfoInterface);
        this.logUtil_NoTemplateTransformInfoObjectConfig = LogUtil.getInstance();
            this._newNoTemplateTransformInfoObjectConfig0(transformInfoInterface);
        }
        else if (args.length == 2) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final document : Document = args[1];
            super(transformInfoInterface, document);
        this.logUtil_NoTemplateTransformInfoObjectConfig = LogUtil.getInstance();
            this._newNoTemplateTransformInfoObjectConfig1(transformInfoInterface, document);
        }
        else if (args.length == 3) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final name : String = args[1];
            final type : String = args[2];
            super(transformInfoInterface, name, type);
        this.logUtil_NoTemplateTransformInfoObjectConfig = LogUtil.getInstance();
            this._newNoTemplateTransformInfoObjectConfig2(transformInfoInterface, name, type);
        }
    }

    private function _newNoTemplateTransformInfoObjectConfig0(transformInfoInterface : TransformInfoInterface) : Void {
    }

    private function _newNoTemplateTransformInfoObjectConfig1(transformInfoInterface : TransformInfoInterface, document : Document) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    private function _newNoTemplateTransformInfoObjectConfig2(transformInfoInterface : TransformInfoInterface, name : String, type : String) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    // throws Exception
    public function generate(objectConfigDocument : Document) : Document {
        var docString : String = XmlDocumentHelper.toString(objectConfigDocument);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_NoTemplateTransformInfoObjectConfig.putF("Initial ObjectConfig: " + docString, this, "generate()");
        }
        var storeName : String = this.getTransformInfoInterface().getStoreName();
        var viewName : String = this.getTransformInfoInterface().getName();
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        final VARKEY : String = TransformInfoObjectConfigData.getInstance().VARKEY;
        hashMap.put(VARKEY + jre.lang.JavaField.text(StoreFrontData.getInstance().NAME), storeName);
        hashMap.put(VARKEY + jre.lang.JavaField.text(TransformInfoData.getInstance().OWNER), viewName);
        var pageName : String = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getTransformInfoInterface().getStoreName());
        hashMap.put(VARKEY + jre.lang.JavaField.text(TransformInfoData.getInstance().PARTIAL), pageName);
        var replace : Replace = new Replace(hashMap);
        var newObjectConfigDocument : Document = DomDocumentHelper.create(replace.all(docString));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_NoTemplateTransformInfoObjectConfig.putF("Final ObjectConfig: " + XmlDocumentHelper.toString(newObjectConfigDocument), this, "generate()");
        }
        return newObjectConfigDocument;
    }

}

