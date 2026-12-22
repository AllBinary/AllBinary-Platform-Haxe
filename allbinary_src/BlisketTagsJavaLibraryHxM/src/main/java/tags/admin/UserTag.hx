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
package tags.admin;

//import javax.servlet.jsp.JspTagException;
import org.allbinary.business.user.role.UserRoleData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.sql.SqlStrings;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;

class UserTag extends StoreValidationTransformTag {
    private var role : String = null;
    public function new() {
        super();
    }

    public function setRole(value : String) : Void {
        this.role = value;
        this.getPropertiesHashMap().put(UserRoleData.NAME, this.role);
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.NEW) == 0) {
                    this.setName("New User View");
                    this.setObjectFile("views.admin.user.NewUserView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), SqlStrings.getInstance().INSERT_INTO) == 0) {
                    this.setName("Add Validation User View");
                    this.setObjectFile("views.admin.user.AddValidationUserView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
                    this.setName("Validation User View");
                    this.setObjectFile("views.admin.user.ViewValidationUserView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.EDIT) == 0) {
                    this.setName("Validation User View");
                    this.setObjectFile("views.admin.user.EditValidationUserView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), SqlStrings.getInstance().UPDATE) == 0) {
                    this.setName("Update Validation User View");
                    this.setObjectFile("views.admin.user.UpdateValidationUserView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0) {
                    this.setName("Delete Validation User View");
                    this.setObjectFile("views.admin.user.DeleteValidationUserView");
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
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

