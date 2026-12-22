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
package views.generic.address.shipping;

//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.user.address.StreetAddress;
import org.allbinary.business.user.address.StreetAddressData;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import views.business.context.modules.storefront.HttpStoreComponentView;
import views.generic.address.StatesView;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class ShippingAddressView extends HttpStoreComponentView implements DomNodeInterface {
    public final logUtil_ShippingAddressView : LogUtil;
    private var request : HttpServletRequest;
    public var streetAddress : StreetAddress = null;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_ShippingAddressView = LogUtil.getInstance();
        var httpTransformInfoInterface : TransformInfoHttpInterface = (cast this.getTransformInfoInterface() : TransformInfoHttpInterface);
        this.request = (cast httpTransformInfoInterface.getPageContext().getRequest() : HttpServletRequest);
    }

    public function getRequest() : HttpServletRequest {
        return this.request;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        try {
            var formNode : Node = document.createElement(StreetAddressData.FORM);
            formNode.appendChild(this.streetAddress.toXmlNode(document));
            return formNode;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR)) {
                this.logUtil_ShippingAddressView.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            throw e;
        }
    }

    public function addDomNodeInterfaces() : Void {
        this.addDomNodeInterface((cast this : DomNodeInterface));
        this.addDomNodeInterface((cast new StatesView() : DomNodeInterface));
    }

    // throws Exception
    public override function view_() : String {
        try {
            this.addDomNodeInterfaces();
            return super.view_();
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)) {
                this.logUtil_ShippingAddressView.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
        }
    }

}

