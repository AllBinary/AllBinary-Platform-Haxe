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

@:allow(org.allbinary.image.gui) class RotationImageJPanel extends JPanel implements ImageProcessedVisitor {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final imageStrings : ImageStrings;
    private var imageProcessorInput : ImageProcessorInput;
    private var result : BufferedImage = null;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.imageStrings = ImageStrings.getInstance();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
    }

    public function process() : Void {
        new RotationImageJPanel_Anon_process_1(this).start();
    }

    private function initComponents() : Void {
        this.jPanel1 = new RIJP_Anon_initComponents_1_00lfx7a(this);
        this.jPanel2 = new JPanel();
        this.jLabel1 = new JLabel();
        this.generateJButton = new JButton();
        this.totalAngleJComboBox = new JComboBox();
        this.jLabel3 = new JLabel();
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.jPanel3 = new JPanel();
        this.jLabel2 = new JLabel();
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.LEADING).add(0, 436, Short.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.LEADING).add(0, 227, Short.MAX_VALUE));
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new RIJP_Anon_initComponents_2_17202ng(this));
        this.totalAngleJComboBox.setModel(new DefaultComboBoxModel(haxe.ds.Vector.fromArrayCopy(([this.commonStrings.UP, this.commonStrings.DOWN, "-90", "90"] : Array<String>))));
        this.totalAngleJComboBox.addActionListener(new RIJP_Anon_initComponents_3_1tj1vcq(this));
        this.jLabel3.setText("Total Angle:");
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        var jPanel2Layout : GroupLayout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(jLabel1).addPreferredGap(LayoutStyle.RELATED).add(jLabel3).addPreferredGap(LayoutStyle.RELATED).add(totalAngleJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.RELATED).add(writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.RELATED).add(generateJButton).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(GroupLayout.BASELINE).add(jLabel1).add(generateJButton).add(totalAngleJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).add(jLabel3).add(writeOverOriginalJCheckBox)));
        this.jLabel2.setText("Results:");
        var jPanel3Layout : GroupLayout = new GroupLayout(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(jLabel2).addContainerGap(377, Short.MAX_VALUE)));
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(GroupLayout.LEADING).add(jLabel2));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(GroupLayout.TRAILING, jPanel2, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().addContainerGap().add(jPanel3, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(layout.createSequentialGroup().add(jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.UNRELATED).add(jPanel3, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.RELATED).add(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
    }

    private function generateJButtonActionPerformed(evt : ActionEvent) : Void {
        this.process();
    }

    private function totalAngleJComboBoxActionPerformed(evt : ActionEvent) : Void {
    }

    private var generateJButton : JButton = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jLabel3 : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var jPanel2 : JPanel = null;
    private var jPanel3 : JPanel = null;
    private var totalAngleJComboBox : JComboBox = null;
    private var writeOverOriginalJCheckBox : JCheckBox = null;
    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
    }

    // throws IOException
    public function visit(generatedBufferedImage : BufferedImage, name : String, index : Int) : Void {
        this.result = generatedBufferedImage;
        this.getParent().repaint();
        var file : File = this.imageProcessorInput.getFiles()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected()) {
            var filePath : String = file.getAbsolutePath();
            var extensionIndex : Int = filePath.indexOf(jre.lang.JavaString.text(this.imageStrings.PNG_EXTENSION));
            filePath = Std.string(new StringMaker().append(filePath.substring(0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).append(name).append(this.imageStrings.PNG_EXTENSION));
            file = new File(filePath);
        }
        final isWritten : Bool = ImageIO.write((cast this.result : RenderedImage), imageStrings.PNG, file);
        this.logUtil.putF("File: " + file + " Wrote: " + isWritten, this, this.commonStrings.RUN);
    }

}

