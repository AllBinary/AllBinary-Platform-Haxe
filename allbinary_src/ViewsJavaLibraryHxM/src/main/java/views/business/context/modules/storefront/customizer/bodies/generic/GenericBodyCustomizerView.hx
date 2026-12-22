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
package views.business.context.modules.storefront.customizer.bodies.generic;

import org.allbinary.business.page.PageData;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.StoreTransformer;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation;
import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil;
import org.apache.commons.lang3.StringEscapeUtils;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import views.business.context.modules.storefront.HttpStoreComponentView;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class GenericBodyCustomizerView extends HttpStoreComponentView implements DomNodeInterface {
    public final logUtil_GenericBodyCustomizerView : LogUtil;
    public var body : GenericBodyValidation = null;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_GenericBodyCustomizerView = LogUtil.getInstance();
    }

    // throws Exception
    public function addDomNodeInterfaces() : Void {
        this.addDomNodeInterface((cast this.body : DomNodeInterface));
        this.addDomNodeInterface((cast this : DomNodeInterface));
    }

    private static final NAME : String = "None";
    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var pageName : String = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getWeblisketSession().getStoreName());
        if (StringValidationUtil.getInstance().isEmpty(pageName)) {
            pageName = GenericBodyCustomizerView.NAME;
        }
        return ModDomHelper.createNameValueNodes(document, PageData.getInstance().NAME, pageName);
    }

    // throws Exception
    public override function view_() : String {
        try {
            this.addDomNodeInterfaces();
            var success : String = XmlDocumentHelper.toString(this.getDoc());
            var result : String = new StoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return StringEscapeUtils.unescapeHtml3(result);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)) {
                this.logUtil_GenericBodyCustomizerView.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
        }
    }

}

