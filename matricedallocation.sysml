package RAL_Allocation {

    package Parts {

        /* ===== DEFINITIONS DES COMPOSANTS PHYSIQUES ===== */

        part def SmartPhone;
        part def RobotNettoyeur;
        part def StationRechargeEvacuation;

        part def CarteElectronique;
        part def CarteStation;
        part def MicroControleur;
        part def MemoireFlash;
        part def UniteWifi;
        part def ControleurMoteurs;

        part def CapteursObstacles;
        part def CapteursSurface;
        part def CapteursSalete;
        part def CapteursBrosse;
        part def CapteurFiltre;

        part def MoteursDeplacement;
        part def Aspirateur;
        part def Brosse;
        part def Filtre;
        part def UniteLavage;
        part def ReservoirDechets;
        part def Compacteur;
        part def Batterie;

        part def UniteAlimentation;
        part def SystemeEvacuation;
        part def MagasinSachets;
        part def CapteurSachet;
        part def ReservoirsLiquides;
        part def CapteursNiveau;
        part def PortCharge;


        /* ===== DEFINITIONS DES BLOCS FONCTIONNELS ===== */

        part def InterfaceApplication;
        part def GestionnaireCommunication;
        part def ModuleAppairage;
        part def ModuleProgrammation;
        part def ModulePilotageNettoyage;
        part def ModuleCartographie;
        part def ModuleNavigation;
        part def ModuleAnalyseSurface;
        part def ModuleAdaptationNettoyage;
        part def ModuleAspiration;
        part def ModuleLavage;
        part def ModuleGestionEnergie;
        part def ModuleRecharge;
        part def ModuleCompactage;
        part def ModuleTransfertStockage;
        part def ModuleReservoirsLiquides;
        part def ModuleSurveillanceNiveaux;
        part def ModuleAcquisitionEtat;
        part def ModuleDiagnostic;
        part def ModuleGuideEntretien;
        part def BaseDeDonnees;
    }

    private import Parts::*;


    /* ===== ARCHITECTURE PHYSIQUE ===== */

    part smartPhone : SmartPhone;

    part robot : RobotNettoyeur {
        part carteElectronique : CarteElectronique {

            part microControleur : MicroControleur;
            part memoireFlash : MemoireFlash;
            part uniteWifi : UniteWifi;
            part controleurMoteurs : ControleurMoteurs;

            part capteursObstacles : CapteursObstacles;
            part capteursSurface : CapteursSurface;
            part capteursSalete : CapteursSalete;
            part capteursBrosse : CapteursBrosse;
            part capteurFiltre : CapteurFiltre;

            part moteursDeplacement : MoteursDeplacement;
            part aspirateur : Aspirateur;
            part brosse : Brosse;
            part filtre : Filtre;
            part uniteLavage : UniteLavage;
            part reservoirDechets : ReservoirDechets;
            part compacteur : Compacteur;
            part batterie : Batterie;
        }
    }

    part station : StationRechargeEvacuation {
        part carteStation : CarteStation;
        part uniteAlimentation : UniteAlimentation;
        part systemeEvacuation : SystemeEvacuation;
        part magasinSachets : MagasinSachets;
        part capteurSachet : CapteurSachet;
        part reservoirsLiquides : ReservoirsLiquides;
        part capteursNiveau : CapteursNiveau;
        part portCharge : PortCharge;
    }


    /* ===== BLOCS FONCTIONNELS ===== */

    part interfaceApplication : InterfaceApplication;
    part gestionnaireCommunication : GestionnaireCommunication;
    part moduleAppairage : ModuleAppairage;
    part moduleProgrammation : ModuleProgrammation;
    part modulePilotageNettoyage : ModulePilotageNettoyage;
    part moduleCartographie : ModuleCartographie;
    part moduleNavigation : ModuleNavigation;
    part moduleAnalyseSurface : ModuleAnalyseSurface;
    part moduleAdaptationNettoyage : ModuleAdaptationNettoyage;
    part moduleAspiration : ModuleAspiration;
    part moduleLavage : ModuleLavage;
    part moduleGestionEnergie : ModuleGestionEnergie;
    part moduleRecharge : ModuleRecharge;
    part moduleCompactage : ModuleCompactage;
    part moduleTransfertStockage : ModuleTransfertStockage;
    part moduleReservoirsLiquides : ModuleReservoirsLiquides;
    part moduleSurveillanceNiveaux : ModuleSurveillanceNiveaux;
    part moduleAcquisitionEtat : ModuleAcquisitionEtat;
    part moduleDiagnostic : ModuleDiagnostic;
    part moduleGuideEntretien : ModuleGuideEntretien;
    part baseDeDonnees : BaseDeDonnees;


    /* ===== ALLOCATIONS ===== */

    /* Application et communication */

    allocate interfaceApplication to smartPhone;

    allocate gestionnaireCommunication to robot.carteElectronique.uniteWifi;
    allocate gestionnaireCommunication to station.carteStation;

    allocate moduleAppairage to robot.carteElectronique.microControleur;


    /* Programmation et pilotage */

    allocate moduleProgrammation to robot.carteElectronique.microControleur;
    allocate moduleProgrammation to robot.carteElectronique.memoireFlash;

    allocate modulePilotageNettoyage to robot.carteElectronique.microControleur;

    allocate baseDeDonnees to robot.carteElectronique.memoireFlash;


    /* Cartographie et navigation */

    allocate moduleCartographie to robot.carteElectronique.microControleur;

    allocate moduleNavigation to robot.carteElectronique.microControleur;
    allocate moduleNavigation to robot.carteElectronique.capteursObstacles;
    allocate moduleNavigation to robot.carteElectronique.moteursDeplacement;


    /* Analyse et adaptation du nettoyage */

    allocate moduleAnalyseSurface to robot.carteElectronique.microControleur;
    allocate moduleAnalyseSurface to robot.carteElectronique.capteursSurface;
    allocate moduleAnalyseSurface to robot.carteElectronique.capteursSalete;

    allocate moduleAdaptationNettoyage to robot.carteElectronique.microControleur;


    /* Fonctions de nettoyage */

    allocate moduleAspiration to robot.carteElectronique.aspirateur;
    allocate moduleAspiration to robot.carteElectronique.brosse;

    allocate moduleLavage to robot.carteElectronique.uniteLavage;


    /* Gestion de l'énergie et recharge */

    allocate moduleGestionEnergie to robot.carteElectronique.microControleur;
    allocate moduleGestionEnergie to robot.carteElectronique.batterie;

    allocate moduleRecharge to station.carteStation;
    allocate moduleRecharge to station.uniteAlimentation;
    allocate moduleRecharge to station.portCharge;


    /* Déchets et consommables */

    allocate moduleCompactage to robot.carteElectronique.compacteur;

    allocate moduleTransfertStockage to robot.carteElectronique.reservoirDechets;
    allocate moduleTransfertStockage to station.systemeEvacuation;
    allocate moduleTransfertStockage to station.magasinSachets;

    allocate moduleReservoirsLiquides to station.reservoirsLiquides;

    allocate moduleSurveillanceNiveaux to station.capteurSachet;
    allocate moduleSurveillanceNiveaux to station.capteursNiveau;


    /* Maintenance préventive */

    allocate moduleAcquisitionEtat to robot.carteElectronique.capteursBrosse;
    allocate moduleAcquisitionEtat to robot.carteElectronique.capteurFiltre;

    allocate moduleDiagnostic to robot.carteElectronique.microControleur;

    allocate moduleGuideEntretien to smartPhone;
}