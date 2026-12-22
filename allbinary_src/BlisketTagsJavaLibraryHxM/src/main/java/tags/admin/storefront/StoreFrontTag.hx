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
package tags.admin.storefront;

//import javax.servlet.jsp.JspTagException;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;

class StoreFrontTag extends StoreValidationTransformTag {
    public function new() {
        super();
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0) {
                    this.setName("Add Validation StoreFront View");
                    this.setObjectFile("views.admin.storefront.AddValidationStoreFrontView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
                    throw new jre.lang.JavaException("View not implemented");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.EDIT) == 0) {
                    this.setName("Edit Validation StoreFront View");
                    this.setObjectFile("views.admin.storefront.EditValidationStoreFrontView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0) {
                    this.setName("Update Validation StoreFront View");
                    this.setObjectFile("views.admin.storefront.UpdateValidationStoreFrontView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0) {
                    this.setName("Delete Validation StoreFront View");
                    this.setObjectFile("views.admin.storefront.DeleteValidationStoreFrontView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.BACKUP) == 0) {
                    throw new jre.lang.JavaException("View not implemented");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.RESTORE) == 0) {
                    throw new jre.lang.JavaException("View not implemented");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.DROP) == 0) {
                    throw new jre.lang.JavaException("View not implemented");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.CREATE) == 0) {
                    throw new jre.lang.JavaException("View not implemented");
                } else {
                    throw new jre.lang.JavaException("No Such View Command: " + this.getCommand());
                }
                return super.doStartTag();
            }
            throw new jre.lang.JavaException("Command Null");
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

