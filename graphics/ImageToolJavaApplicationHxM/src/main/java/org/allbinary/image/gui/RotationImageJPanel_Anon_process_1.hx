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
package org.allbinary.image.gui;

//import java.awt.Graphics;
//import java.awt.image.BufferedImage;
//import java.awt.image.RenderedImage;
import jre.io.File;
import jre.io.IOException;
//import javax.imageio.ImageIO;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.image.ImageArrayRotationUtil;
import org.allbinary.media.image.ImageProcessedVisitor;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
import org.jdesktop.layout.GroupLayout;
import org.jdesktop.layout.LayoutStyle;

@:allow(org.allbinary.image.gui) class RotationImageJPanel_Anon_process_1 extends Thread {
    public var jouter : RotationImageJPanel;
    public function new(jouter : RotationImageJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final angleAsString : String = (cast jouter.totalAngleJComboBox.getSelectedItem() : String);
            ImageArrayRotationUtil.getInstance().process(jouter.getImageProcessorInput(), angleAsString, jouter);
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

