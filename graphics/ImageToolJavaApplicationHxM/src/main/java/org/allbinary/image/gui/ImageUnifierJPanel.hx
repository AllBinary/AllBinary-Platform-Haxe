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

//import java.awt.image.BufferedImage;
import jre.io.File;
//import javax.swing.DefaultListModel;
//import javax.swing.ImageIcon;
//import javax.swing.Icon;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileWrapperUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.media.image.ImageUnifierCell;
import org.allbinary.media.image.ImageUnifierProperties;
import org.allbinary.media.image.ImageUnifierUtil;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.media.image.ImagesRatioUtil;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import java.awt.event.KeyAdapter;
import jre.awt.event.KeyEvent;
//import java.beans.PropertyChangeEvent;
//import java.beans.PropertyChangeListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class ImageUnifierJPanel extends JPanel implements ImageProcessorInputCompositeInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final imageStrings : ImageStrings;
    private final imagesRatioUtil : ImagesRatioUtil;
    private var imageProcessorInput : ImageProcessorInput = null;
    private var icon : haxe.ds.Vector<ImageIconUnique> = null;
    private var imageUnifierProperties : ImageUnifierProperties = null;
    private var result : BufferedImage = null;
    private var isImageFillIn : Bool;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.imageStrings = ImageStrings.getInstance();
        this.imagesRatioUtil = ImagesRatioUtil.getInstance();
        this.isImageFillIn = true;
        this.initComponents();
        this.setImageProcessorInput(imageProcessorInput);
    }

    public function init() : Void {
        try {
            final imageProcessorInput : ImageProcessorInput = this.getImageProcessorInput();
            final bufferedImageArray : haxe.ds.Vector<BufferedImage> = imageProcessorInput.getBufferedImageArray();
            this.icon = haxe.ds.Vector.fromArrayCopy([for (index in 0...bufferedImageArray.length) null]);
            final defaultListModel : DefaultListModel = new DefaultListModel();
            for (index in 0...bufferedImageArray.length) {
                final width : Float = bufferedImageArray[index].getWidth();
                final height : Float = bufferedImageArray[index].getHeight();
                final newWidth : Int = 52;
                final oldRatio : Float = width / height;
                final newHeight : Int = jre.lang.JavaMath.d2i((newWidth / oldRatio));
                final iconBufferedImage : BufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[index], newWidth, newHeight, true);
                this.icon[index] = new ImageIconUnique(iconBufferedImage, index);
                defaultListModel.addElement(this.icon[index]);
            }
            this.imageJList.setModel(defaultListModel);
            this.updateOnPropertiesChange();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
    }

    private function updateImage(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.updateImage_();
            return null;
        }
        if (args.length == 1) {
            this.updateImage_BufferedImageArray(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: updateImage");
    }

    private function updateImage_() : Void {
        try {
            final bufferedImageArray : haxe.ds.Vector<BufferedImage> = this.getImageProcessorInput().getBufferedImageArray();
            final tempBufferedImageArray : haxe.ds.Vector<BufferedImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...bufferedImageArray.length) null]);
            for (index in 0...bufferedImageArray.length) {
                final indexedImageIcon : ImageIconUnique = (cast this.imageJList.getModel().getElementAt(index) : ImageIconUnique);
                final bufferedImage : BufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], this.imageUnifierProperties.getImageUnifierCell().getWidth(), this.imageUnifierProperties.getImageUnifierCell().getHeight(), false);
                tempBufferedImageArray[index] = bufferedImage;
            }
            var totalImages : Int = jre.lang.JavaNumber.toInt(this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns());
            var averageRatio : Float = this.imagesRatioUtil.getAverage(tempBufferedImageArray, totalImages);
            var averageRatioString : String = Std.string(averageRatio);
            if (averageRatioString.length > 4) {
                averageRatioString = averageRatioString.substring(0, 4);
            }
            this.avgRatioJTextField.setText(averageRatioString);
            this.fudgeItJButton.setEnabled(false);
            if (!this.imagesRatioUtil.isEqual(tempBufferedImageArray, totalImages)) {
                if (this.isImageFillIn) {
                    this.fudgeItJButton.setEnabled(true);
                }
            }
            this.updateImage(tempBufferedImageArray);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateImage", e);
        }
    }

    private function updateImageWithFudgedImages() : Void {
        try {
            final bufferedImageArray : haxe.ds.Vector<BufferedImage> = this.getImageProcessorInput().getBufferedImageArray();
            final tempBufferedImageArray : haxe.ds.Vector<BufferedImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...bufferedImageArray.length) null]);
            for (index in 0...bufferedImageArray.length) {
                final indexedImageIcon : ImageIconUnique = (cast this.imageJList.getModel().getElementAt(index) : ImageIconUnique);
                final bufferedImage : BufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], this.imageUnifierProperties.getImageUnifierCell().getWidth(), this.imageUnifierProperties.getImageUnifierCell().getHeight(), false);
                tempBufferedImageArray[index] = bufferedImage;
            }
            final totalImages : Int = jre.lang.JavaNumber.toInt(this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns());
            final averageRatio : Float = this.imagesRatioUtil.getAverage(tempBufferedImageArray, totalImages);
            final fudgedBufferedImageArray : haxe.ds.Vector<BufferedImage> = imagesRatioUtil.fudge(tempBufferedImageArray, totalImages, averageRatio);
            this.updateImage(fudgedBufferedImageArray);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateImageWithFudgedImages", e);
        }
    }

    private function updateImage_BufferedImageArray(tempBufferedImageArray : haxe.ds.Vector<BufferedImage>) : Void {
        this.result = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, this.imageUnifierProperties);
        final image : Icon = new ImageIcon(this.result);
        final label : JLabel = new JLabel(image);
        this.jScrollPane2.getViewport().add(label);
        this.updateUI();
    }

    private function updateOnPropertiesChange() : Void {
        if (jre.lang.JavaString.length(this.rowsJTextField.getText()) > 0 && jre.lang.JavaString.length(this.columnsJTextField.getText()) > 0 && jre.lang.JavaString.length(this.cellWidthJTextField.getText()) > 0 && jre.lang.JavaString.length(this.cellHeightJTextField.getText()) > 0) {
            this.imageUnifierProperties = new ImageUnifierProperties();
            this.imageUnifierProperties.setRows(this.rowsJTextField.getText());
            this.imageUnifierProperties.setColumns(this.columnsJTextField.getText());
            final imageUnifierCell : ImageUnifierCell = new ImageUnifierCell(this.cellWidthJTextField.getText(), this.cellHeightJTextField.getText());
            this.imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
            final cellRatio : Float = (jre.lang.JavaNumber.toFloat(imageUnifierCell.getWidth())/ jre.lang.JavaNumber.toFloat(imageUnifierCell.getHeight()));
            var cellRatioString : String = Std.string(cellRatio);
            if (cellRatioString.length > 4) {
                cellRatioString = cellRatioString.substring(0, 4);
            }
            this.cellRatioJTextField.setText(cellRatioString);
            this.updateImage();
        }
    }

    private function initComponents() : Void {
        final commonPhoneStrings : CommonPhoneStrings = CommonPhoneStrings.getInstance();
        this.jScrollPane1 = new JScrollPane();
        this.imageJList = new JList();
        this.jScrollPane2 = new JScrollPane();
        this.jPanel1 = new JPanel();
        this.jButton1 = new JButton();
        this.upJButton = new JButton();
        this.downJButton = new JButton();
        this.fudgeItJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.columnsJTextField = new JTextField();
        this.jLabel1 = new JLabel();
        this.rowsJTextField = new JTextField();
        this.jLabel3 = new JLabel();
        this.cellWidthJTextField = new JTextField();
        this.jLabel4 = new JLabel();
        this.cellHeightJTextField = new JTextField();
        this.jLabel5 = new JLabel();
        this.cellRatioJTextField = new JTextField();
        this.jLabel6 = new JLabel();
        this.avgRatioJTextField = new JTextField();
        this.jButton2 = new JButton();
        this.jButtonOrder = new JButton();
        setMinimumSize(new Dimension(500, 375));
        setPreferredSize(new Dimension(0, 0));
        this.imageJList.setMinimumSize(new Dimension(50, 0));
        this.jScrollPane1.setViewportView(this.imageJList);
        this.jButton1.setText("Save");
        this.jButton1.addActionListener(new ImageUnifierJPanel_Anon_initComponents_1(this));
        this.upJButton.setText("Up");
        this.upJButton.addActionListener(new ImageUnifierJPanel_Anon_initComponents_2(this));
        this.downJButton.setText("Down");
        this.downJButton.addActionListener(new ImageUnifierJPanel_Anon_initComponents_3(this));
        this.fudgeItJButton.setText("Fudge It!");
        this.fudgeItJButton.addActionListener(new ImageUnifierJPanel_Anon_initComponents_4(this));
        this.jLabel2.setText("Columns:");
        this.columnsJTextField.setText(commonPhoneStrings.TWO);
        this.columnsJTextField.addActionListener(new ImageUnifierJPanel_Anon_initComponents_5(this));
        this.columnsJTextField.addPropertyChangeListener(new ImageUnifierJPanel_Anon_initComponents_6(this));
        this.columnsJTextField.addKeyListener(new ImageUnifierJPanel_Anon_initComponents_7(this));
        this.jLabel1.setText("Rows:");
        this.rowsJTextField.setText(commonPhoneStrings.TWO);
        this.rowsJTextField.addActionListener(new ImageUnifierJPanel_Anon_initComponents_8(this));
        this.jLabel3.setText("Cell Width:");
        this.cellWidthJTextField.setText("200");
        this.cellWidthJTextField.addActionListener(new ImageUnifierJPanel_Anon_initComponents_9(this));
        this.jLabel4.setText("Cell Height:");
        this.cellHeightJTextField.setText("150");
        this.cellHeightJTextField.addActionListener(new IUJP_Anon_initComponents_10_0bo5nim(this));
        this.jLabel5.setText("Cell Ratio:");
        this.cellRatioJTextField.setEditable(false);
        this.jLabel6.setText("Avg Image Ratio:");
        this.avgRatioJTextField.setEditable(false);
        this.jButton2.setText(this.commonStrings.UPDATE);
        this.jButton2.addActionListener(new IUJP_Anon_initComponents_11_0ptuoyg(this));
        this.jButtonOrder.setText("Order");
        this.jButtonOrder.addActionListener(new IUJP_Anon_initComponents_12_1ieyyxu(this));
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel1Layout.createSequentialGroup().addContainerGap().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(jButton1, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(upJButton, GroupLayout.PREFERRED_SIZE, 71, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 10, Short.MAX_VALUE).addComponent(downJButton, GroupLayout.PREFERRED_SIZE, 70, GroupLayout.PREFERRED_SIZE)).addComponent(fudgeItJButton, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 99, GroupLayout.PREFERRED_SIZE)).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 96, GroupLayout.PREFERRED_SIZE)).addComponent(avgRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(jLabel6, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(cellRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(jLabel5, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(cellHeightJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(cellWidthJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(jButton2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jLabel2).addComponent(jLabel1)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(rowsJTextField, GroupLayout.DEFAULT_SIZE, 103, Short.MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(columnsJTextField, GroupLayout.DEFAULT_SIZE, 102, Short.MAX_VALUE).addGap(1, 1, 1)))).addComponent(jButtonOrder, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE)).addContainerGap()));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addContainerGap().addComponent(jButton1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(upJButton).addComponent(downJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jButtonOrder).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(fudgeItJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel2).addComponent(columnsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(rowsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(cellWidthJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(cellHeightJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jButton2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(cellRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(7, 7, 7).addComponent(jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(avgRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(66, 66, 66)));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jScrollPane1, GroupLayout.PREFERRED_SIZE, 84, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jScrollPane2, GroupLayout.DEFAULT_SIZE, 527, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(jPanel1, GroupLayout.Alignment.LEADING, 0, 445, Short.MAX_VALUE).addComponent(jScrollPane2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, Short.MAX_VALUE).addComponent(jScrollPane1, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, Short.MAX_VALUE)).addContainerGap()));
    }

    private function jButton2ActionPerformed(evt : ActionEvent) : Void {
        this.updateOnPropertiesChange();
    }

    private function columnsJTextFieldKeyPressed(evt : KeyEvent) : Void {
    }

    private function columnsJTextFieldKeyTyped(evt : KeyEvent) : Void {
    }

    private function columnsJTextFieldPropertyChange(evt : PropertyChangeEvent) : Void {
    }

    private function fudgeItJButtonActionPerformed(evt : ActionEvent) : Void {
        this.updateImageWithFudgedImages();
    }

    private function cellHeightJTextFieldActionPerformed(evt : ActionEvent) : Void {
        this.updateOnPropertiesChange();
    }

    private function cellWidthJTextFieldActionPerformed(evt : ActionEvent) : Void {
        this.updateOnPropertiesChange();
    }

    private function columnsJTextFieldActionPerformed(evt : ActionEvent) : Void {
        this.updateOnPropertiesChange();
    }

    private function rowsJTextFieldActionPerformed(evt : ActionEvent) : Void {
        this.updateOnPropertiesChange();
    }

    private function jButton1ActionPerformed(evt : ActionEvent) : Void {
        try {
            final fileArray : haxe.ds.Vector<File> = this.imageProcessorInput.getFiles();
            final file : File = fileArray[0];
            var filePath : String = file.getAbsolutePath();
            final extensionIndex : Int = filePath.indexOf(jre.lang.JavaString.text(this.imageStrings.PNG_EXTENSION));
            filePath = Std.string(new StringMaker().append(filePath.substring(0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).appendint(jre.lang.JavaNumber.toInt(this.imageUnifierProperties.getColumns())).append("_By_").appendint(jre.lang.JavaNumber.toInt(this.imageUnifierProperties.getRows())).append("_Unified").append(this.imageStrings.PNG_EXTENSION));
            this.logUtil.putF("New File Path: " + filePath, this, StringUtil.getInstance().EMPTY_STRING);
            final outputFile : File = new File(filePath);
            ImagePersistanceUtil.getInstance().saveWithBatik(FileWrapperUtil.wrapFile(outputFile), this.result);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "jButton1ActionPerformed", e);
        }
    }

    private function downJButtonActionPerformed(evt : ActionEvent) : Void {
        var index : Int = this.imageJList.getSelectedIndex();
        var defaultListModel : DefaultListModel = (cast this.imageJList.getModel() : DefaultListModel);
        if (index >= 0 && index + 1 < defaultListModel.size()) {
            var indexedImageIcon : ImageIconUnique = (cast defaultListModel.remove(index) : ImageIconUnique);
            defaultListModel.insertElementAt(indexedImageIcon, index + 1);
            this.imageJList.setSelectedIndex(index + 1);
            this.updateImage();
        }
    }

    private function upJButtonActionPerformed(evt : ActionEvent) : Void {
        var index : Int = this.imageJList.getSelectedIndex();
        if (index > 0) {
            var defaultListModel : DefaultListModel = (cast this.imageJList.getModel() : DefaultListModel);
            var indexedImageIcon : ImageIconUnique = (cast defaultListModel.remove(index) : ImageIconUnique);
            defaultListModel.insertElementAt(indexedImageIcon, index - 1);
            this.imageJList.setSelectedIndex(index - 1);
            this.updateImage();
        }
    }

    private function jButtonOrderActionPerformed(evt : ActionEvent) : Void {
        var defaultListModel : DefaultListModel = (cast this.imageJList.getModel() : DefaultListModel);
        var size : Int = defaultListModel.size();
        var last : Int = size - 1;
        {
            var index : Int = last;
            while (index >= 0) {
            var indexedImageIcon : ImageIconUnique = (cast defaultListModel.remove(last) : ImageIconUnique);
            defaultListModel.insertElementAt(indexedImageIcon, last - index);
                index--;
            }
        }
        if (size > 0) {
            this.imageJList.setSelectedIndex(0);
            this.updateImage();
        }
    }

    private var avgRatioJTextField : JTextField = null;
    private var cellHeightJTextField : JTextField = null;
    private var cellRatioJTextField : JTextField = null;
    private var cellWidthJTextField : JTextField = null;
    private var columnsJTextField : JTextField = null;
    private var downJButton : JButton = null;
    private var fudgeItJButton : JButton = null;
    private var imageJList : JList = null;
    private var jButton1 : JButton = null;
    private var jButton2 : JButton = null;
    private var jButtonOrder : JButton = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jLabel3 : JLabel = null;
    private var jLabel4 : JLabel = null;
    private var jLabel5 : JLabel = null;
    private var jLabel6 : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var jScrollPane1 : JScrollPane = null;
    private var jScrollPane2 : JScrollPane = null;
    private var rowsJTextField : JTextField = null;
    private var upJButton : JButton = null;
    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
        this.init();
    }

}

