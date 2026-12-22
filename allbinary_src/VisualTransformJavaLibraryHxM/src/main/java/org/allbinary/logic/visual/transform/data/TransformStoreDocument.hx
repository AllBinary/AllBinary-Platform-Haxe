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
package org.allbinary.logic.visual.transform.data;

//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.business.context.modules.storefront.StoreFrontViewFactory;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.communication.http.request.session.WeblisketSession;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.search.SearchRequest;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformStoreDocument extends TransformHttpRequestDocument {
    public var logUtil_TransformStoreDocument : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TransformStoreDocument);
        if (args.length == 2) {
            final pageContext : PageContext = args[0];
            final weblisketSession : WeblisketSession = args[1];
            super(pageContext, weblisketSession);
        this.logUtil_TransformStoreDocument = LogUtil.getInstance();
            this._newTransformStoreDocument0(pageContext, weblisketSession);
        }
        else if (args.length == 1) {
            final searchRequest : SearchRequest = args[0];
            super(searchRequest);
        this.logUtil_TransformStoreDocument = LogUtil.getInstance();
            this._newTransformStoreDocument1(searchRequest);
        }
    }

    private function _newTransformStoreDocument0(pageContext : PageContext, weblisketSession : WeblisketSession) : Void {
        try {
            var storeName : String = weblisketSession.getStoreName();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_TransformStoreDocument.putF("Using Session StoreName: " + storeName, this, this.commonStrings.CONSTRUCTOR);
            }
            this.getBaseNode().appendChild(StoreFrontViewFactory.getInstance(storeName).toXmlNode(this.getDoc()));
            this.getBaseNode().appendChild(new RequestParams((cast pageContext.getRequest() : HttpServletRequest)).toXmlNode(this.getDoc()));
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_TransformStoreDocument.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
        }
    }

    private function _newTransformStoreDocument1(searchRequest : SearchRequest) : Void {
        try {
            this.getBaseNode().appendChild(StoreFrontViewFactory.getInstance(searchRequest.getStoreFront().getName()).toXmlNode(this.getDoc()));
            this.getBaseNode().appendChild(searchRequest.getParams().getParamsNode(this.getDoc()));
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_TransformStoreDocument.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
        }
    }

}

