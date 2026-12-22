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
package views.business.context.modules.storefront.customizer.includes.globals;

import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import views.business.context.modules.storefront.HttpStoreComponentView;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class GlobalsView extends HttpStoreComponentView implements DomNodeInterface {
    public final logUtil_GlobalsView : LogUtil;
    public var globalsValidation : GlobalsValidation;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_GlobalsView = LogUtil.getInstance();
        this.globalsValidation = new GlobalsValidation(this.getWeblisketSession().getStoreName());
    }

    public function addDomNodeInterfaces() : Void {
        this.addDomNodeInterface((cast this.globalsValidation : DomNodeInterface));
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        try {
            return this.globalsValidation.toXmlNode(document);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR)) {
                this.logUtil_GlobalsView.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            throw e;
        }
    }

    // throws Exception
    public override function view_() : String {
        try {
            this.addDomNodeInterfaces();
            return super.view_();
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_GlobalsView.put(commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
        }
    }

}

