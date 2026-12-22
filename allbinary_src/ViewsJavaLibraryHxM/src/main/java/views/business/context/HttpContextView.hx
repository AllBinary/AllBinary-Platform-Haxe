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
package views.business.context;

import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.ContextTransformer;
import org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import views.HttpComponentView;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class HttpContextView extends HttpComponentView {
    public final logUtil_HttpContextView : LogUtil;
    public final commonStrings_HttpContextView : CommonStrings;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_HttpContextView = LogUtil.getInstance();
        this.commonStrings_HttpContextView = CommonStrings.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_HttpContextView.putF("View Name: " + transformInfoInterface.getName(), this, this.commonStrings_HttpContextView.CONSTRUCTOR);
        }
        this.setTransformDocumentInterface(TransformHttpRequestDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()));
    }

    // throws Exception
    public override function view_() : String {
        try {
            this.toXmlDoc();
            var success : String = XmlDocumentHelper.toString(this.getDoc());
            var result : String = new ContextTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return result;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_HttpContextView.put(this.commonStrings_HttpContextView.EXCEPTION, this, "view", e);
            }
            throw e;
        }
    }

}

