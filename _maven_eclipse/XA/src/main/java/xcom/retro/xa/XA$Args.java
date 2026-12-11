

package xcom.retro.xa ;


import java.util.Map ;
import java.util.Properties ;

import org.apache.commons.cli.CommandLine ;
import org.apache.commons.cli.Option ;
import org.apache.commons.cli.Options ;
import org.apache.commons.io.FilenameUtils ;
import org.apache.commons.lang3.StringUtils ;
import org.slf4j.Logger ;

import xcom.utils4j.CLArgs ;
import xcom.utils4j.logging.aspects.api.annotations.Log ;


@Log
public class XA$Args extends Tool$Args {

	/**
	 * The valid command line options.
	 */

	public static final String $Arg_Binary = "b" ;
	public static final String $ArgLong_Binary = "binary" ;
	public static final Option $ArgOption_Binary = Option.builder($Arg_Binary).longOpt($ArgLong_Binary).optionalArg(true).hasArg(true) //
			.argName("[fnSpec]").desc("generate assembly binary").build() ;

	public static final String $Arg_Format = "f" ;
	public static final String $ArgLong_Format = "format" ;
	public static final Option $ArgOption_Format = Option.builder($Arg_Format).longOpt($ArgLong_Format).hasArg(true) //
			.argName("{format}").desc("specify binray format").build() ;

	public static final String $Arg_List = "l" ;
	public static final String $ArgLong_List = "list" ;
	public static final Option $ArgOption_List = Option.builder($Arg_List).longOpt($ArgLong_List).optionalArg(true).hasArg(true) //
			.argName("[fnSpec]").desc("generate assembly listing").build() ;

	public static final String $Arg_Processor = "p" ;
	public static final String $ArgLong_Processor = "processor" ;
	public static final Option $ArgOption_Processor = Option.builder($Arg_Processor).longOpt($ArgLong_Processor).hasArg(true) //
			.argName("{processor}").desc("specify processor").build() ;

	public static final String $ArgLong_Source = "source" ;
	public static final Option $ArgOption_Source = Option.builder().longOpt($ArgLong_Source).optionalArg(true).hasArg(true) //
			.argName("{fnSpec}").desc("specify source").build() ;

	public static final String $Arg_XRef = "x" ;
	public static final String $ArgLong_XRef = "xref" ;
	public static final Option $ArgOption_XRef = Option.builder($Arg_XRef).longOpt($ArgLong_XRef).hasArg(true).optionalArg(true) //
			.argName("[fnSpec]").desc("generate cross reference listing").build() ;


	public static final Options CommandLineOptions = new Options() ;
	static {
		CommandLineOptions.addOption(CLArgOption_Help) ;
		CommandLineOptions.addOption(CLArgOption_Log) ;
		CommandLineOptions.addOption(CLArgOption_Version) ;

		CommandLineOptions.addOption($ArgOption_Binary) ;
		CommandLineOptions.addOption($ArgOption_Format) ;
		CommandLineOptions.addOption(Tool$ArgOption_Library) ;
		CommandLineOptions.addOption($ArgOption_List) ;
		CommandLineOptions.addOption($ArgOption_XRef) ;
		CommandLineOptions.addOption($ArgOption_Processor) ;
		CommandLineOptions.addOption($ArgOption_Source) ;
	}

	static {
		CommandLineOptionsPreReqs.put($ArgLong_Format, null) ;
		CommandLineOptionsPreReqs.put($ArgLong_Processor, null) ;
		CommandLineOptionsPreReqs.put($ArgLong_Source, $ArgLong_Processor) ;
		CommandLineOptionsPreReqs.put($ArgLong_Binary, $ArgLong_Source) ;
		CommandLineOptionsPreReqs.put($ArgLong_List, $ArgLong_Source) ;
		CommandLineOptionsPreReqs.put($ArgLong_XRef, $ArgLong_Source) ;
	}


	public XA$Args(final CommandLine cmd, final Properties props, final String[] args, final Logger logger) {
		super(cmd, props, args, logger) ;
	}


	//
	//
	//


	public String decodeArg_binary(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props,
			final Map<String, Object> ctx, final Logger logger) {

		final String bin = StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_Binary)) ;

		if ( bin.isEmpty() ) {
			final String srcFSpec = cmd.getOptionValue($ArgLong_Source) ;
			final String srcDSpec = FilenameUtils.getFullPath(srcFSpec) ;
			final String srcFNSpec = FilenameUtils.getName(srcFSpec) ;
			final String[] srcFNParts = srcFNSpec.split("\\.") ;

			return srcDSpec + srcFNParts[0] + ".bin" ;
		}


		return bin ;
	}


	public String decodeArg_format(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props,
			final Map<String, Object> ctx, final Logger logger) {

		String format = StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_Format)) ;

		if ( format.isEmpty() )
			format = props.getProperty("XA.extruder.default") ;


		return format ;
	}


	public String decodeArg_list(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props, final Map<String, Object> ctx,
	final Logger logger) {

		final String list = StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_List)) ;

		if ( list.isEmpty() ) {
			final String srcFSpec = cmd.getOptionValue($ArgLong_Source) ;
			final String srcDSpec = FilenameUtils.getFullPath(srcFSpec) ;
			final String srcFNSpec = FilenameUtils.getName(srcFSpec) ;
			final String[] srcFNParts = srcFNSpec.split("\\.") ;

			return srcDSpec + srcFNParts[0] + ".lis" ;
		}


		return list ;
	}


	public String decodeArg_processor(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props,
			final Map<String, Object> ctx, final Logger logger) {

		return StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_Processor)) ;
	}


	public String decodeArg_source(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props,
			final Map<String, Object> ctx, final Logger logger) {

		final String source = cmd.getOptionValue($ArgLong_Source) ;


		if ( StringUtils.trimToEmpty(source).isEmpty() )
			throw new IllegalArgumentException("Must specify source file for assembly.") ;

		if ( FilenameUtils.getName(source).isEmpty() || FilenameUtils.getBaseName(source).isEmpty() || FilenameUtils.getExtension(source).isEmpty() )
			throw new IllegalArgumentException("") ;


		return source ;
	}


	public String decodeArg_xref(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props, final Map<String, Object> ctx,
	final Logger logger) {

		final String xref = StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_XRef)) ;

		if ( xref.isEmpty() ) {
			final String srcFSpec = cmd.getOptionValue($ArgLong_Source) ;
			final String srcDSpec = FilenameUtils.getFullPath(srcFSpec) ;
			final String srcFNSpec = FilenameUtils.getName(srcFSpec) ;
			final String[] srcFNParts = srcFNSpec.split("\\.") ;

			return srcDSpec + srcFNParts[0] + ".lis" ;
		}


		return xref ;
	}


	//
	//
	//

	public static Map<String, Object> decodeMiscArgs(final CLArgs $args, final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props, final Map<String, Object> ctx,
			final Logger logger) {

//		decodedArgs.put($ArgLong_Processor, decodeMiscArg_processor(decodedArgs, cmd, props, ctx, logger)) ;

		return decodedArgs ;
	}


//	static String decodeMiscArg_processor(final Map<String, Object> decodedArgs, final CommandLine cmd, final Properties props, final Map<String, Object> ctx,
//			final Logger logger) {
//
//		if ( !StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_Provision)).isEmpty() )
//			return StringUtils.trimToEmpty(cmd.getOptionValue($ArgLong_Provision)) ;
//
//
//		String builds = (String) decodedArgs.get($ArgLong_Builds) ;
//
//		return builds.substring(0, builds.indexOf((String) props.get($Prop_ProvisionBuildsFolder)) - 1) ;
//	}
}
