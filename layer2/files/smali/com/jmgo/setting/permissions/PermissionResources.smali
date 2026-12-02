.class final Lcom/jmgo/setting/permissions/PermissionResources;
.super Ljava/lang/Object;
.source "PermissionResources.java"


# static fields
.field static final APPLY:I = 0x7f0a06f8

.field static final APP_IDS:[I

.field static final DETAIL_ROOT:I = 0x7f0a06f7

.field static final ENTRY:I = 0x7f0a06f5

.field static final GROUP:I = 0x7f0a038f

.field static final KEYS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final LAYOUT:I = 0x7f0d0180

.field static final LIST_ROOT:I = 0x7f0a06f6

.field static final MESSAGE:I = 0x7f0a06f9

.field static final OP_IDS:[I

.field static final TITLE:I = 0x7f0a045b


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 11
    const/16 v0, 0x200

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/jmgo/setting/permissions/PermissionResources;->APP_IDS:[I

    .line 12
    const/16 v0, 0xa

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lcom/jmgo/setting/permissions/PermissionResources;->OP_IDS:[I

    .line 13
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "ACCESS_COARSE_LOCATION"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "READ_LOGS"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "RECORD_AUDIO"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "WRITE_SECURE_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "RUN_ANY_IN_BACKGROUND"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "SYSTEM_ALERT_WINDOW"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "QUERY_ALL_PACKAGES"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "REQUEST_INSTALL_PACKAGES"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "RUN_IN_BACKGROUND"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "DEVICE_IDLE"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/permissions/PermissionResources;->KEYS:Ljava/util/List;

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0a0720
        0x7f0a0721
        0x7f0a0722
        0x7f0a0723
        0x7f0a0724
        0x7f0a0725
        0x7f0a0726
        0x7f0a0727
        0x7f0a0728
        0x7f0a0729
        0x7f0a072a
        0x7f0a072b
        0x7f0a072c
        0x7f0a072d
        0x7f0a072e
        0x7f0a072f
        0x7f0a0730
        0x7f0a0731
        0x7f0a0732
        0x7f0a0733
        0x7f0a0734
        0x7f0a0735
        0x7f0a0736
        0x7f0a0737
        0x7f0a0738
        0x7f0a0739
        0x7f0a073a
        0x7f0a073b
        0x7f0a073c
        0x7f0a073d
        0x7f0a073e
        0x7f0a073f
        0x7f0a0740
        0x7f0a0741
        0x7f0a0742
        0x7f0a0743
        0x7f0a0744
        0x7f0a0745
        0x7f0a0746
        0x7f0a0747
        0x7f0a0748
        0x7f0a0749
        0x7f0a074a
        0x7f0a074b
        0x7f0a074c
        0x7f0a074d
        0x7f0a074e
        0x7f0a074f
        0x7f0a0750
        0x7f0a0751
        0x7f0a0752
        0x7f0a0753
        0x7f0a0754
        0x7f0a0755
        0x7f0a0756
        0x7f0a0757
        0x7f0a0758
        0x7f0a0759
        0x7f0a075a
        0x7f0a075b
        0x7f0a075c
        0x7f0a075d
        0x7f0a075e
        0x7f0a075f
        0x7f0a0760
        0x7f0a0761
        0x7f0a0762
        0x7f0a0763
        0x7f0a0764
        0x7f0a0765
        0x7f0a0766
        0x7f0a0767
        0x7f0a0768
        0x7f0a0769
        0x7f0a076a
        0x7f0a076b
        0x7f0a076c
        0x7f0a076d
        0x7f0a076e
        0x7f0a076f
        0x7f0a0770
        0x7f0a0771
        0x7f0a0772
        0x7f0a0773
        0x7f0a0774
        0x7f0a0775
        0x7f0a0776
        0x7f0a0777
        0x7f0a0778
        0x7f0a0779
        0x7f0a077a
        0x7f0a077b
        0x7f0a077c
        0x7f0a077d
        0x7f0a077e
        0x7f0a077f
        0x7f0a0780
        0x7f0a0781
        0x7f0a0782
        0x7f0a0783
        0x7f0a0784
        0x7f0a0785
        0x7f0a0786
        0x7f0a0787
        0x7f0a0788
        0x7f0a0789
        0x7f0a078a
        0x7f0a078b
        0x7f0a078c
        0x7f0a078d
        0x7f0a078e
        0x7f0a078f
        0x7f0a0790
        0x7f0a0791
        0x7f0a0792
        0x7f0a0793
        0x7f0a0794
        0x7f0a0795
        0x7f0a0796
        0x7f0a0797
        0x7f0a0798
        0x7f0a0799
        0x7f0a079a
        0x7f0a079b
        0x7f0a079c
        0x7f0a079d
        0x7f0a079e
        0x7f0a079f
        0x7f0a07a0
        0x7f0a07a1
        0x7f0a07a2
        0x7f0a07a3
        0x7f0a07a4
        0x7f0a07a5
        0x7f0a07a6
        0x7f0a07a7
        0x7f0a07a8
        0x7f0a07a9
        0x7f0a07aa
        0x7f0a07ab
        0x7f0a07ac
        0x7f0a07ad
        0x7f0a07ae
        0x7f0a07af
        0x7f0a07b0
        0x7f0a07b1
        0x7f0a07b2
        0x7f0a07b3
        0x7f0a07b4
        0x7f0a07b5
        0x7f0a07b6
        0x7f0a07b7
        0x7f0a07b8
        0x7f0a07b9
        0x7f0a07ba
        0x7f0a07bb
        0x7f0a07bc
        0x7f0a07bd
        0x7f0a07be
        0x7f0a07bf
        0x7f0a07c0
        0x7f0a07c1
        0x7f0a07c2
        0x7f0a07c3
        0x7f0a07c4
        0x7f0a07c5
        0x7f0a07c6
        0x7f0a07c7
        0x7f0a07c8
        0x7f0a07c9
        0x7f0a07ca
        0x7f0a07cb
        0x7f0a07cc
        0x7f0a07cd
        0x7f0a07ce
        0x7f0a07cf
        0x7f0a07d0
        0x7f0a07d1
        0x7f0a07d2
        0x7f0a07d3
        0x7f0a07d4
        0x7f0a07d5
        0x7f0a07d6
        0x7f0a07d7
        0x7f0a07d8
        0x7f0a07d9
        0x7f0a07da
        0x7f0a07db
        0x7f0a07dc
        0x7f0a07dd
        0x7f0a07de
        0x7f0a07df
        0x7f0a07e0
        0x7f0a07e1
        0x7f0a07e2
        0x7f0a07e3
        0x7f0a07e4
        0x7f0a07e5
        0x7f0a07e6
        0x7f0a07e7
        0x7f0a07e8
        0x7f0a07e9
        0x7f0a07ea
        0x7f0a07eb
        0x7f0a07ec
        0x7f0a07ed
        0x7f0a07ee
        0x7f0a07ef
        0x7f0a07f0
        0x7f0a07f1
        0x7f0a07f2
        0x7f0a07f3
        0x7f0a07f4
        0x7f0a07f5
        0x7f0a07f6
        0x7f0a07f7
        0x7f0a07f8
        0x7f0a07f9
        0x7f0a07fa
        0x7f0a07fb
        0x7f0a07fc
        0x7f0a07fd
        0x7f0a07fe
        0x7f0a07ff
        0x7f0a0800
        0x7f0a0801
        0x7f0a0802
        0x7f0a0803
        0x7f0a0804
        0x7f0a0805
        0x7f0a0806
        0x7f0a0807
        0x7f0a0808
        0x7f0a0809
        0x7f0a080a
        0x7f0a080b
        0x7f0a080c
        0x7f0a080d
        0x7f0a080e
        0x7f0a080f
        0x7f0a0810
        0x7f0a0811
        0x7f0a0812
        0x7f0a0813
        0x7f0a0814
        0x7f0a0815
        0x7f0a0816
        0x7f0a0817
        0x7f0a0818
        0x7f0a0819
        0x7f0a081a
        0x7f0a081b
        0x7f0a081c
        0x7f0a081d
        0x7f0a081e
        0x7f0a081f
        0x7f0a0820
        0x7f0a0821
        0x7f0a0822
        0x7f0a0823
        0x7f0a0824
        0x7f0a0825
        0x7f0a0826
        0x7f0a0827
        0x7f0a0828
        0x7f0a0829
        0x7f0a082a
        0x7f0a082b
        0x7f0a082c
        0x7f0a082d
        0x7f0a082e
        0x7f0a082f
        0x7f0a0830
        0x7f0a0831
        0x7f0a0832
        0x7f0a0833
        0x7f0a0834
        0x7f0a0835
        0x7f0a0836
        0x7f0a0837
        0x7f0a0838
        0x7f0a0839
        0x7f0a083a
        0x7f0a083b
        0x7f0a083c
        0x7f0a083d
        0x7f0a083e
        0x7f0a083f
        0x7f0a0840
        0x7f0a0841
        0x7f0a0842
        0x7f0a0843
        0x7f0a0844
        0x7f0a0845
        0x7f0a0846
        0x7f0a0847
        0x7f0a0848
        0x7f0a0849
        0x7f0a084a
        0x7f0a084b
        0x7f0a084c
        0x7f0a084d
        0x7f0a084e
        0x7f0a084f
        0x7f0a0850
        0x7f0a0851
        0x7f0a0852
        0x7f0a0853
        0x7f0a0854
        0x7f0a0855
        0x7f0a0856
        0x7f0a0857
        0x7f0a0858
        0x7f0a0859
        0x7f0a085a
        0x7f0a085b
        0x7f0a085c
        0x7f0a085d
        0x7f0a085e
        0x7f0a085f
        0x7f0a0860
        0x7f0a0861
        0x7f0a0862
        0x7f0a0863
        0x7f0a0864
        0x7f0a0865
        0x7f0a0866
        0x7f0a0867
        0x7f0a0868
        0x7f0a0869
        0x7f0a086a
        0x7f0a086b
        0x7f0a086c
        0x7f0a086d
        0x7f0a086e
        0x7f0a086f
        0x7f0a0870
        0x7f0a0871
        0x7f0a0872
        0x7f0a0873
        0x7f0a0874
        0x7f0a0875
        0x7f0a0876
        0x7f0a0877
        0x7f0a0878
        0x7f0a0879
        0x7f0a087a
        0x7f0a087b
        0x7f0a087c
        0x7f0a087d
        0x7f0a087e
        0x7f0a087f
        0x7f0a0880
        0x7f0a0881
        0x7f0a0882
        0x7f0a0883
        0x7f0a0884
        0x7f0a0885
        0x7f0a0886
        0x7f0a0887
        0x7f0a0888
        0x7f0a0889
        0x7f0a088a
        0x7f0a088b
        0x7f0a088c
        0x7f0a088d
        0x7f0a088e
        0x7f0a088f
        0x7f0a0890
        0x7f0a0891
        0x7f0a0892
        0x7f0a0893
        0x7f0a0894
        0x7f0a0895
        0x7f0a0896
        0x7f0a0897
        0x7f0a0898
        0x7f0a0899
        0x7f0a089a
        0x7f0a089b
        0x7f0a089c
        0x7f0a089d
        0x7f0a089e
        0x7f0a089f
        0x7f0a08a0
        0x7f0a08a1
        0x7f0a08a2
        0x7f0a08a3
        0x7f0a08a4
        0x7f0a08a5
        0x7f0a08a6
        0x7f0a08a7
        0x7f0a08a8
        0x7f0a08a9
        0x7f0a08aa
        0x7f0a08ab
        0x7f0a08ac
        0x7f0a08ad
        0x7f0a08ae
        0x7f0a08af
        0x7f0a08b0
        0x7f0a08b1
        0x7f0a08b2
        0x7f0a08b3
        0x7f0a08b4
        0x7f0a08b5
        0x7f0a08b6
        0x7f0a08b7
        0x7f0a08b8
        0x7f0a08b9
        0x7f0a08ba
        0x7f0a08bb
        0x7f0a08bc
        0x7f0a08bd
        0x7f0a08be
        0x7f0a08bf
        0x7f0a08c0
        0x7f0a08c1
        0x7f0a08c2
        0x7f0a08c3
        0x7f0a08c4
        0x7f0a08c5
        0x7f0a08c6
        0x7f0a08c7
        0x7f0a08c8
        0x7f0a08c9
        0x7f0a08ca
        0x7f0a08cb
        0x7f0a08cc
        0x7f0a08cd
        0x7f0a08ce
        0x7f0a08cf
        0x7f0a08d0
        0x7f0a08d1
        0x7f0a08d2
        0x7f0a08d3
        0x7f0a08d4
        0x7f0a08d5
        0x7f0a08d6
        0x7f0a08d7
        0x7f0a08d8
        0x7f0a08d9
        0x7f0a08da
        0x7f0a08db
        0x7f0a08dc
        0x7f0a08dd
        0x7f0a08de
        0x7f0a08df
        0x7f0a08e0
        0x7f0a08e1
        0x7f0a08e2
        0x7f0a08e3
        0x7f0a08e4
        0x7f0a08e5
        0x7f0a08e6
        0x7f0a08e7
        0x7f0a08e8
        0x7f0a08e9
        0x7f0a08ea
        0x7f0a08eb
        0x7f0a08ec
        0x7f0a08ed
        0x7f0a08ee
        0x7f0a08ef
        0x7f0a08f0
        0x7f0a08f1
        0x7f0a08f2
        0x7f0a08f3
        0x7f0a08f4
        0x7f0a08f5
        0x7f0a08f6
        0x7f0a08f7
        0x7f0a08f8
        0x7f0a08f9
        0x7f0a08fa
        0x7f0a08fb
        0x7f0a08fc
        0x7f0a08fd
        0x7f0a08fe
        0x7f0a08ff
        0x7f0a0900
        0x7f0a0901
        0x7f0a0902
        0x7f0a0903
        0x7f0a0904
        0x7f0a0905
        0x7f0a0906
        0x7f0a0907
        0x7f0a0908
        0x7f0a0909
        0x7f0a090a
        0x7f0a090b
        0x7f0a090c
        0x7f0a090d
        0x7f0a090e
        0x7f0a090f
        0x7f0a0910
        0x7f0a0911
        0x7f0a0912
        0x7f0a0913
        0x7f0a0914
        0x7f0a0915
        0x7f0a0916
        0x7f0a0917
        0x7f0a0918
        0x7f0a0919
        0x7f0a091a
        0x7f0a091b
        0x7f0a091c
        0x7f0a091d
        0x7f0a091e
        0x7f0a091f
    .end array-data

    :array_1
    .array-data 4
        0x7f0a06fa
        0x7f0a06fb
        0x7f0a06fc
        0x7f0a06fd
        0x7f0a06fe
        0x7f0a06ff
        0x7f0a0700
        0x7f0a0701
        0x7f0a0702
        0x7f0a0703
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
