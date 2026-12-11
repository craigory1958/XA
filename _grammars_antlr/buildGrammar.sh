#!/bin/bash

    source ~/BashUtils.sh


    declare -a _args=("$@")

    BashUtils_decodeDashDashArguments _args
    BashUtils_echoBashSignature "###" $0 _args


    echo "buildGranner.sh - ANTLR build grammer utility"


    antlr_uPFam_="${_args[0]}"
    antlr_uP_="${_args[1]}"
    antlr_uPVer_="${_args[2]}"
    antlr_asmbVer_="${_args[3]}"
    antlr_dirsVer_="${_args[4]}"
    antlr_exprVer_="${_args[5]}"
    #antlr_cmd_="${_args[6]}"


    ProjectBase_PSpec="${_cwgBase__Home}"
    ANTLRTool_FSpec="${_cwgBase}/Eclipse/antlr-4.13.2-complete.jar"

    GrammerSource_DSpec="${ProjectBase_PSpec}/Computer-Architecture/Retro-Computing/XA/grammars"
    GrammerCompileDSpec="${ProjectBase_PSpec}/Computer-Architecture/Retro-Computing/XA/__eclipse/XA/target/generated-sources/antlr4"
    GrammerWorkspaceDSpec="${ProjectBase_PSpec}/Computer-Architecture/Retro-Computing/XA/grammars/__workspace"


    bashParmRead=false

    if [[ -z "${antlr_uPFam_}" ]] ;  then

        # Build list of microprocessor familiess ...
        declare -A uPFams
        for dir in ${GrammerSource_DSpec}/processors/*/ ;  do
            uPFam=$( sed -e "s|${GrammerSource_DSpec}/processors/_||" -e "s|/||" <<< ${dir} )
            uPFams[${uPFam}]=${uPFam}
        done

        # Display microprocessor families ...
        echo ""
        n=1
        for uPFam in $( printf "%s\n" ${!uPFams[@]}  |  sort ) ;  do
            printf "[%d] %s\n" ${n} ${uPFam}
            ((n++))
        done

        read  -p "uP Family []? " antlr_uPFam_
        bashParmRead=true

        # Decode microprocessor family selected ...
        n=1
        for uPFam in $( printf "%s\n" ${!uPFams[@]}  |  sort ) ;  do
            if [[ ${antlr_uPFam_} -eq ${n} ]] ;  then antlr_uPFam_=${uPFam} ;  fi
            ((n++))
        done
    fi


    if [[ -n "${antlr_uPFam_}" && -z "${antlr_uP_}" ]] ;  then

        # Build list of microprocessors ...
        declare -A uPs
        for file in ${GrammerSource_DSpec}/processors/_${antlr_uPFam_}/* ;  do
            uP=$( sed -e "s|${GrammerSource_DSpec}/processors/_${antlr_uPFam_}/||" -e "s|_v*.*||" <<< ${file} )
            uPs[${uP}]=${uP}
        done

        # Display microprocessors ...
        echo ""
        n=1
        for uP in $( printf "%s\n" ${!uPs[@]}  |  sort ) ;  do
            printf "[%d] %s\n" ${n} ${uP}
            ((n++))
        done

        read -p "Microprocessor []: " antlr_uP_
        bashParmRead=true

        # Decode microprocessor selected ...
        n=1
        for uP in $( printf "%s\n" ${!uPs[@]}  |  sort ) ;  do
            if [[ ${antlr_uP_} -eq ${n} ]] ;  then antlr_uP_=${uP} ;  fi
            ((n++))
        done
    fi


    if [[ -n "${antlr_uPFam_}" && -z "${antlr_uPVer_}" ]] ;  then

        # Build list of microprocessors grammer versions...
        declare -A uPVers
        for file in ${GrammerSource_DSpec}/processors/_${antlr_uPFam_}/${antlr_uP_}_* ;  do
            uPVer=$( sed -e "s|${GrammerSource_DSpec}/processors/_${antlr_uPFam_}/${antlr_uP_}_||" -e "s|\.[^.]*$||" <<< ${file} )
            uPVers[${uPVer}]=${uPVer}
        done

        # Display microprocessors grammer versions ...
        echo ""
        n=1
        for uPVer in $( printf "%s\n" ${!uPVers[@]}  |  sort ) ;  do
            printf "[%d] %s\n" ${n} ${uPVer}
            ((n++))
        done

        read -p "${antlr_uP_} Version [$((n -1))]: " antlr_uPVer_
        bashParmRead=true

        # Decode microprocessors grammer version selected ...
         if [[ -z "${antlr_uPVer_}" ]] ;  then antlr_uPVer_=$((n -1)) ;  fi

           n=1
        for uPVer in $( printf "%s\n" ${!uPVers[@]}  |  sort ) ;  do
            if [[ ${antlr_uPVer_} -eq ${n} ]] ;  then antlr_uPVer_=${uPVer} ;  fi
            ((n++))
        done
    fi


    if [[ -n "${antlr_uPFam_}" && -z "${antlr_asmbVer_}" ]] ;  then

        # Build list of assembly grammer versions...
        declare -A asmbVers
        for file in ${GrammerSource_DSpec}/_assemblies/* ;  do
            asmbVer=$( sed -e "s|${GrammerSource_DSpec}/_assemblies/Assembly_||" -e "s|\.[^.]*$||" <<< ${file} )
            asmbVers[${asmbVer}]=${asmbVer}
        done

        # Display assembly grammer versions ...
        echo ""
        n=1
        for asmbVer in $( printf "%s\n" ${!asmbVers[@]}  |  sort ) ;  do
            printf "[%d] %s\n" ${n} ${asmbVer}
            ((n++))
        done

        read -p "Assembly Version [$((n -1))]: " antlr_asmbVer_
        bashParmRead=true

        # Decode assembly grammer version selected ...
          if [[ -z "${antlr_asmbVer_}" ]] ;  then antlr_asmbVer_=$((n -1)) ;  fi

           n=1
        for asmbVer in $( printf "%s\n" ${!asmbVers[@]}  |  sort ) ;  do
            if [[ ${antlr_asmbVer_} -eq ${n} ]] ;  then antlr_asmbVer_=${asmbVer} ;  fi
            ((n++))
        done
    fi


    if [[ -n "${antlr_uPFam_}" && -z "${antlr_dirsVer_}" ]] ;  then

        # Build list of directive grammer versions...
        declare -A dirsVers
        for file in ${GrammerSource_DSpec}/_directives/* ;  do
            dirsVer=$( sed -e "s|${GrammerSource_DSpec}/_directives/Directives_||" -e "s|\.[^.]*$||" <<< ${file} )
            dirsVers[${dirsVer}]=${dirsVer}
        done

        # Display directive grammer versions ...
        echo ""
        n=1
        for dirsVer in $( printf "%s\n" ${!dirsVers[@]}  |  sort ) ;  do
            printf "[%d] %s\n" ${n} ${dirsVer}
            ((n++))
        done

        read -p "Directives Version [$((n -1))]: " antlr_dirsVer_
        bashParmRead=true

        # Decode directive grammer version selected ...
          if [[ -z "${antlr_dirsVer_}" ]] ;  then antlr_dirsVer_=$((n -1)) ;  fi

           n=1
        for dirsVer in $( printf "%s\n" "${!dirsVers[@]}"  |  sort ) ;  do
            if [[ ${antlr_dirsVer_} -eq ${n} ]] ;  then antlr_dirsVer_=${dirsVer} ;  fi
            ((n++))
        done
    fi


    if [[ -n "${antlr_uPFam_}" && -z "${antlr_exprVer_}" ]] ;  then

        # Build list of expression grammer versions...
        declare -A exprVers
        for file in ${GrammerSource_DSpec}/_expressions/* ;  do
            exprVer=$( sed -e "s|${GrammerSource_DSpec}/_expressions/Expressions_||" -e "s|\.[^.]*$||" <<< ${file} )
            exprVers[${exprVer}]=${exprVer}
        done

        # Display expression grammer versions ...
        echo ""
        n=1
        for exprVer in $( printf "%s\n" "${!exprVers[@]}"  |  sort ) ;  do
            printf "[%d] %s\n" ${n} ${exprVer}
            ((n++))
        done

        read -p "Expressions Version [$((n -1))]: " antlr_exprVer_
        bashParmRead=true

        # Decode expression grammer version selected ...
        if [[ -z "${antlr_exprVer_}" ]] ;  then antlr_exprVer_=$((n -1)) ;  fi

           n=1
        for exprVer in $( printf "%s\n" ${!exprVers[@]}  |  sort ) ;  do
            if [[ ${antlr_exprVer_} -eq ${n} ]] ;  then antlr_exprVer_=${exprVer} ;  fi
            ((n++))
        done
    fi


    #if [[ -n "${antlr_uPFam_}" && -z "${antlr_cmd_}" ]] ;  then
    #
    #	antlr_cmd_Default="B"
    #
    #	echo ""
    #	echo "[B] Build"
    #	echo "[C] Compile"
    #	echo "[D] Deploy"
    #	echo "[K] Clean"
    #
    #	read -p "Command [${antlr_cmd_Default}]: " antlr_cmd_
    #	bashParmRead=true
    #
    #	if [[ -z "${antlr_cmd_}" ]] ;  then antlr_cmd_=${antlr_cmd_Default} ;  fi
    #	if [[ "${antlr_cmd_^^}" == "B" ]] ;  then antlr_cmd_="BUILD" ;  fi
    #	if [[ "${antlr_cmd_^^}" == "C" ]] ;  then antlr_cmd_="COMPILE" ;  fi
    #	if [[ "${antlr_cmd_^^}" == "D" ]] ;  then antlr_cmd_="DEPLOY" ;  fi
    #	if [[ "${antlr_cmd_^^}" == "K" ]] ;  then antlr_cmd_="CLEAN" ;  fi
    #fi


    if [[ -n "${antlr_uPFam_}" ]] ;  then

        echo ""
        echo "       uP Family: ${antlr_uPFam_}"
        echo "              uP: ${antlr_uP_}"
        echo "          uP Ver: ${antlr_uPVer_}"
        echo "    Assembly Ver: ${antlr_asmbVer_}"
        echo "  Directives Ver: ${antlr_dirsVer_}"
        #echo " Expressions Ver: ${antlr_exprVer_}"
        echo "         Command: ${antlr_cmd_}"
        echo ""
    fi


    if [[ -n "${antlr_uPFam_}" ]]; then

        asmbHeaderFSpec=_headers/Assembly_Header.g4
        uPHeaderFSpec=_headers/Processor_Header.g4

        if [[ -n "$BashUtils__verbose" ]]; then
            echo ""
            echo ">>> asmbHeaderFSpec ${GrammerSource_DSpec}/${asmbHeaderFSpec}"
            echo ">>> uPHeaderFSpec ${GrammerSource_DSpec}/${uPHeaderFSpec}"
        fi


        asmbSourceFSpec=_assemblies/Assembly_${antlr_asmbVer_}.g4
        dirsSourceFSpec=_directives/Directives_${antlr_dirsVer_}.g4
        exprSourceFSpec=_expressions/Expressions_${antlr_exprVer_}.g4
        uPSourceFSpec=processors/_${antlr_uPFam_}/${antlr_uP_}_${antlr_uPVer_}.g4

        if [[ -n "$BashUtils__verbose" ]]; then
            echo ""
            echo ">>> asmbSourceFSpec ${GrammerSource_DSpec}/${asmbSourceFSpec}"
            echo ">>> dirsSourceFSpec ${GrammerSource_DSpec}/${dirsSourceFSpec}"
            echo ">>> exprSourceFSpec ${GrammerSource_DSpec}/${exprSourceFSpec}"
            echo ">>> uPSourceFSpec ${GrammerSource_DSpec}/${uPSourceFSpec}"
        fi

         echo "    scrubing workspace @${GrammerWorkspaceDSpec} ..."
           rm  -rf ${GrammerWorkspaceDSpec}/*


        asmbTargetFSpec=Assembly.g4

        if [[ -n "$BashUtils__verbose" ]]; then
            echo ""
            echo ">>> asmbTargetFSpec ${GrammerWorkspaceDSpec}/${asmbTargetFSpec}"
        fi


        echo "    provisioning ANTLR Assembly.g4 @${GrammerWorkspaceDSpec}/${asmbTargetFSpec} ..."
        cat  ${GrammerSource_DSpec}/${asmbHeaderFSpec}  >  ${GrammerWorkspaceDSpec}/${asmbTargetFSpec}
        cat  ${GrammerSource_DSpec}/${dirsSourceFSpec}  >>  ${GrammerWorkspaceDSpec}/${asmbTargetFSpec}
        cat  ${GrammerSource_DSpec}/${exprSourceFSpec}  >>  ${GrammerWorkspaceDSpec}/${asmbTargetFSpec}


        uPTargetFSpec=${antlr_uP_}_.g4

        if [[ -n "$BashUtils__verbose" ]]; then
            echo ""
            echo ">>> uPTargetFSpec ${GrammerWorkspaceDSpec}/${uPTargetFSpec}"
        fi

        echo "    provisioning ANTLR uP @${GrammerWorkspaceDSpec}/${uPTargetFSpec} ..."
        cat  ${GrammerSource_DSpec}/${uPHeaderFSpec}  >  ${GrammerWorkspaceDSpec}/${uPTargetFSpec}
        cat  ${GrammerSource_DSpec}/${asmbSourceFSpec}  >>  ${GrammerWorkspaceDSpec}/${uPTargetFSpec}
        cat  ${GrammerSource_DSpec}/${uPSourceFSpec}  >>  ${GrammerWorkspaceDSpec}/${uPTargetFSpec}
        cat  ${GrammerSource_DSpec}/${dirsSourceFSpec}  >>  ${GrammerWorkspaceDSpec}/${uPTargetFSpec}
        cat  ${GrammerSource_DSpec}/${exprSourceFSpec}  >>  ${GrammerWorkspaceDSpec}/${uPTargetFSpec}

        sed  -i "s|\${uP}|${antlr_uP_}|"  ${GrammerWorkspaceDSpec}/${uPTargetFSpec}


        echo "    generating Java sources @${GrammerWorkspaceDSpec}/xcom/retro/xa/antlr ..."
        java  -cp ${ANTLRTool_FSpec}  org.antlr.v4.Tool  -o "${GrammerWorkspaceDSpec}/xcom/retro/xa/antlr"  -package xcom.retro.xa.antlr  ${GrammerWorkspaceDSpec}/Assembly.g4

        echo "    generating Java sources @${GrammerWorkspaceDSpec}/xcom/retro/xa/antlr/processors/${antlr_uP_} ..."
            java  -cp ${ANTLRTool_FSpec}  org.antlr.v4.Tool  -o "${GrammerWorkspaceDSpec}/xcom/retro/xa/antlr/processors/${antlr_uP_}"  -package xcom.retro.xa.antlr.processors.${antlr_uP_}  ${GrammerWorkspaceDSpec}/${antlr_uP_}_.g4
    fi


    echo "done."
