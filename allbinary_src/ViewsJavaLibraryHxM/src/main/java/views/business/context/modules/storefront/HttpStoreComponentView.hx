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
package views.business.context.modules.storefront;

import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.StoreTransformer;
import org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import views.HttpComponentView;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class HttpStoreComponentView extends HttpComponentView {
    public final logUtil_HttpStoreComponentView : LogUtil;
    public final commonStrings_HttpStoreComponentView : CommonStrings;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_HttpStoreComponentView = LogUtil.getInstance();
        this.commonStrings_HttpStoreComponentView = CommonStrings.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_HttpStoreComponentView.putF("View Name: " + transformInfoInterface.getName(), this, this.commonStrings_HttpStoreComponentView.CONSTRUCTOR);
        }
        this.setTransformDocumentInterface(TransformStoreDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()));
    }

    // throws Exception
    public override function view_() : String {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_HttpStoreComponentView.putF(this.commonStrings_HttpStoreComponentView.START, this, "view");
            }
            this.toXmlDoc();
            var success : String = XmlDocumentHelper.toString(this.getDoc());
            var result : String = new StoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return result;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_HttpStoreComponentView.put(this.commonStrings_HttpStoreComponentView.EXCEPTION, this, "view", e);
            }
            throw e;
        }
    }

}

