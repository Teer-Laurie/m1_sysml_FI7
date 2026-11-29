package RAL_VueInterconnexion {

    package Parts {
        /* ports */
        port def BoutonMateriel;
        port def PortCharge;
        port def PortEvacuation;
        port def PortLiquides;
        port def AntenneWifi;

        /* robot */
        part def RobotNettoyeur;
        part def CarteElectronique;
        part def MicroControleur;
        part def MemoireFlash;
        part def UniteCommunicationWifi;
        part def ControleurMoteurs;
        part def CapteursObstacles;
        part def CapteurSurface;
        part def CapteurSalete;
        part def CapteurBrosse;
        part def CapteurFiltre;
        part def MoteurDeplacement;
        part def Aspirateur;
        part def BrossePrincipale;
        part def Filtre;
        part def UniteLavage;
        part def ReservoirDechets;
        part def Compacteur;
        part def Batterie;

        /* station */
        part def StationRechargeEvacuation;
        part def CarteStation;
        part def UniteAlimentationElectrique;
        part def SystemeEvacuation;
        part def MagasinSachets;
        part def CapteurSachet;
        part def ReservoirEau;
        part def ReservoirProduit;
        part def CapteursNiveauLiquides;

        /* application */
        part def Smartphone;

        /* système */
        part def SystemeRAL;
    }

    package Logique {
        part def ArchitectureLogique;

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
    private import Logique::*;

    part systeme : SystemeRAL {

        /* ================= ROBOT ================= */
        part robot : RobotNettoyeur {
            in port boutonCommande : BoutonMateriel;

            part carteElectronique : CarteElectronique {
                part microControleur : MicroControleur;
                part memoire : MemoireFlash;
                part uniteWifi : UniteCommunicationWifi;
                part controleurMoteurs : ControleurMoteurs;
                inout port antenne : AntenneWifi;
                in port alimentation;

                connect microControleur to memoire;
                connect microControleur to uniteWifi;
                connect microControleur to controleurMoteurs;
                connect uniteWifi to antenne;
            }

            part capteursObstacles : CapteursObstacles;
            part capteurSurface : CapteurSurface;
            part capteurSalete : CapteurSalete;
            part capteurBrosse : CapteurBrosse;
            part capteurFiltre : CapteurFiltre;
            part moteurs : MoteurDeplacement[2];
            part aspirateur : Aspirateur;
            part brosse : BrossePrincipale;
            part filtre : Filtre;
            part lavage : UniteLavage;
            part reservoir : ReservoirDechets;
            part compacteur : Compacteur;

            part batterie : Batterie {
                in port charge;
                out port basseTension;
            }

            in port portCharge : PortCharge;
            out port sortieDechets : PortEvacuation;
            in port entreeLiquides : PortLiquides;
            inout port antenneWifi : AntenneWifi;

            /* commande et perception */
            connect boutonCommande to carteElectronique;
            connect capteursObstacles to carteElectronique;
            connect capteurSurface to carteElectronique;
            connect capteurSalete to carteElectronique;

            /* surveillance de l'usure */
            connect brosse to capteurBrosse;
            connect capteurBrosse to carteElectronique;
            connect filtre to capteurFiltre;
            connect capteurFiltre to carteElectronique;

            /* actionneurs */
            connect carteElectronique to moteurs;
            connect carteElectronique to aspirateur;
            connect carteElectronique to lavage;
            connect carteElectronique to compacteur;

            /* chaîne des déchets */
            connect aspirateur to reservoir;
            connect compacteur to reservoir;
            connect reservoir to sortieDechets;

            /* énergie */
            connect portCharge to batterie.charge;
            connect batterie.basseTension to carteElectronique.alimentation;

            /* liquides et communication */
            connect entreeLiquides to lavage;
            connect carteElectronique.antenne to antenneWifi;
        }

        /* ================= STATION ================= */
        part station : StationRechargeEvacuation {
            part carteStation : CarteStation;

            part uniteAlimentationElectrique : UniteAlimentationElectrique {
                in port hauteTension;
                out port basseTension;
            }

            part evacuation : SystemeEvacuation;
            part sachets : MagasinSachets;
            part capteurSachet : CapteurSachet;
            part reservoirEau : ReservoirEau;
            part reservoirProduit : ReservoirProduit;
            part capteursLiquides : CapteursNiveauLiquides;

            in port hauteTension;
            out port sortieCharge : PortCharge;
            in port entreeDechets : PortEvacuation;
            out port sortieLiquides : PortLiquides;
            inout port antenneWifi : AntenneWifi;

            connect hauteTension to uniteAlimentationElectrique.hauteTension;
            connect uniteAlimentationElectrique.basseTension to carteStation;
            connect uniteAlimentationElectrique.basseTension to sortieCharge;

            connect entreeDechets to evacuation;
            connect evacuation to sachets;
            connect capteurSachet to carteStation;
            connect carteStation to evacuation;

            connect reservoirEau to sortieLiquides;
            connect reservoirProduit to sortieLiquides;
            connect capteursLiquides to carteStation;
            connect carteStation to antenneWifi;
        }

        /* ================= SMARTPHONE ================= */
        part smartphone : Smartphone {
            inout port antenneWifi : AntenneWifi;
        }

        /* ================= LIENS ENTRE LES ENSEMBLES ================= */
        connect station.sortieCharge to robot.portCharge;
        connect robot.sortieDechets to station.entreeDechets;
        connect station.sortieLiquides to robot.entreeLiquides;
        connect robot.antenneWifi to smartphone.antenneWifi;
        connect station.antenneWifi to smartphone.antenneWifi;

        /* ================= ARCHITECTURE LOGIQUE ================= */
        part logique : ArchitectureLogique {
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
        }

        /* ================= ALLOCATIONS ================= */
        allocate logique.interfaceApplication to smartphone;
        allocate logique.gestionnaireCommunication to robot.carteElectronique.uniteWifi;
        allocate logique.gestionnaireCommunication to station.carteStation;
        allocate logique.moduleAppairage to robot.carteElectronique.microControleur;
        allocate logique.moduleProgrammation to robot.carteElectronique.microControleur;
        allocate logique.modulePilotageNettoyage to robot.carteElectronique.microControleur;
        allocate logique.moduleCartographie to robot.carteElectronique.microControleur;
        allocate logique.moduleNavigation to robot.carteElectronique.microControleur;
        allocate logique.moduleNavigation to robot.carteElectronique.controleurMoteurs;
        allocate logique.moduleAnalyseSurface to robot.capteurSurface;
        allocate logique.moduleAnalyseSurface to robot.capteurSalete;
        allocate logique.moduleAnalyseSurface to robot.carteElectronique.microControleur;
        allocate logique.moduleAdaptationNettoyage to robot.carteElectronique.microControleur;
        allocate logique.moduleAspiration to robot.aspirateur;
        allocate logique.moduleAspiration to robot.brosse;
        allocate logique.moduleLavage to robot.lavage;
        allocate logique.moduleGestionEnergie to robot.batterie;
        allocate logique.moduleGestionEnergie to robot.carteElectronique.microControleur;
        allocate logique.moduleRecharge to station.uniteAlimentationElectrique;
        allocate logique.moduleCompactage to robot.compacteur;
        allocate logique.moduleTransfertStockage to station.evacuation;
        allocate logique.moduleTransfertStockage to station.sachets;
        allocate logique.moduleReservoirsLiquides to station.reservoirEau;
        allocate logique.moduleReservoirsLiquides to station.reservoirProduit;
        allocate logique.moduleSurveillanceNiveaux to station.capteurSachet;
        allocate logique.moduleSurveillanceNiveaux to station.capteursLiquides;
        allocate logique.moduleSurveillanceNiveaux to station.carteStation;
        allocate logique.moduleAcquisitionEtat to robot.capteurBrosse;
        allocate logique.moduleAcquisitionEtat to robot.capteurFiltre;
        allocate logique.moduleDiagnostic to robot.carteElectronique.microControleur;
        allocate logique.moduleGuideEntretien to smartphone;
        allocate logique.baseDeDonnees to robot.carteElectronique.memoire;
    }
}