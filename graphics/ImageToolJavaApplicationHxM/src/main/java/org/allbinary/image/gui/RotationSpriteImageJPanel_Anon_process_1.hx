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
//import javax.imageio.ImageIO;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.image.ImageJ2SERotationUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.string.CommonPhoneStrings;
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

@:allow(org.allbinary.image.gui) class RotationSpriteImageJPanel_Anon_process_1 extends Thread {
    public var jouter : RotationSpriteImageJPanel;
    public function new(jouter : RotationSpriteImageJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            var generatedBufferedImageArray : haxe.ds.Vector<BufferedImage> = null;
            var imageProcessorInput : ImageProcessorInput = jouter.getImageProcessorInput();
            var bufferedImageArray : haxe.ds.Vector<BufferedImage> = imageProcessorInput.getBufferedImageArray();
            for (index in 0...bufferedImageArray.length) {
                var totalFrames : Null<Int> = Std.parseInt((cast jouter.totalFramesJComboBox.getSelectedItem() : String));
                var totalAngle : Null<Int> = Std.parseInt((cast jouter.totalAngleJComboBox.getSelectedItem() : String));
                generatedBufferedImageArray = ImageJ2SERotationUtil.getInstance().getRotatedImages(bufferedImageArray[index], totalFrames, totalAngle);
                jouter.result = ImageJ2SERotationUtil.getInstance().createSpriteImage(generatedBufferedImageArray);
                jouter.getParent().repaint();
                var file : File = imageProcessorInput.getFiles()[index];
                if (!jouter.writeOverOriginalJCheckBox.isSelected()) {
                    var filePath : String = file.getAbsolutePath();
                    final extensionIndex : Int = filePath.indexOf(jre.lang.JavaString.text(jouter.imageStrings.PNG_EXTENSION));
                    filePath = Std.string(new StringMaker().append(filePath.substring(0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).append("sprite").append(jouter.imageStrings.PNG_EXTENSION));
                    logUtil.putF("New File Path: " + filePath, this, jouter.commonStrings.RUN);
                    file = new File(filePath);
                }
                var isWritten : Bool = ImageIO.write((cast jouter.result : RenderedImage), jouter.imageStrings.PNG, file);
                logUtil.putF("File: " + file + " Wrote: " + isWritten, this, jouter.commonStrings.RUN);
            }
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

