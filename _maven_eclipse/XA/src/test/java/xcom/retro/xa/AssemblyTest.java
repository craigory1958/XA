

package xcom.retro.xa ;


import static org.junit.Assert.assertEquals ;
import static org.junit.Assert.assertTrue ;

import java.io.File ;
import java.io.IOException ;
import java.nio.charset.StandardCharsets ;

import org.apache.commons.io.FileUtils ;
import org.apache.commons.io.FilenameUtils ;
import org.apache.commons.lang3.ArrayUtils ;
import org.junit.Test ;


public class AssemblyTest {

	static final String[] Empty_optArgs = {} ;


	String desc ;
	String srcFSpec ;
	String[] optArgs ;

	String dirSpec ;
	String fSpec ;
	String[] srcArg ;


	public AssemblyTest(final String desc, final String srcFSpec) throws Exception {

		this.desc = desc ;
		this.srcFSpec = srcFSpec ;

		optArgs = Empty_optArgs ;
		dirSpec = FilenameUtils.getFullPath(this.getClass().getResource(srcFSpec).toURI().getPath()) ;
		fSpec = FilenameUtils.getBaseName(FilenameUtils.getBaseName(srcFSpec)) ;
	}


	public AssemblyTest(final String desc, final String srcFSpec, final String... optArgs) throws Exception {

		this.desc = desc ;
		this.srcFSpec = srcFSpec ;
		this.optArgs = optArgs ;

		dirSpec = FilenameUtils.getFullPath(this.getClass().getResource(srcFSpec).toURI().getPath()) ;
		fSpec = FilenameUtils.getBaseName(FilenameUtils.getBaseName(srcFSpec)) ;
	}


	public void assemble(final String asmArg, final String[] optArgs) throws Exception {

		final String[] asmArgs = { asmArg } ;
		final String[] srcArg = { dirSpec + srcFSpec } ;

		final String[] args = ArrayUtils.addAll(ArrayUtils.addAll(asmArgs, optArgs), srcArg) ;

		XA.main(args) ;
	}


	@Test
	public void assembleBinaryTest() throws Exception {

		final String extension = ".bin" ;
		final String expectedFSpec = dirSpec + fSpec + ".expected" + extension ;
		final String actualFSpec = dirSpec + fSpec + extension ;

		if ( new File(expectedFSpec).exists() ) {

			assemble("-b", optArgs) ;

			final boolean equal = compareFileContentIgnoreEOL(expectedFSpec, actualFSpec) ;

			if ( equal )
				assertTrue(equal) ;

			else {
				final String expected = FileUtils.readFileToString(new File(expectedFSpec), StandardCharsets.UTF_8) ;
				final String actual = FileUtils.readFileToString(new File(actualFSpec), StandardCharsets.UTF_8) ;

				assertEquals(expected, actual) ;
			}
		}
	}


	@Test
	public void assembleListingTest() throws Exception {

		final String extension = ".lis" ;
		final String expectedFSpec = dirSpec + fSpec + ".expected" + extension ;
		final String actualFSpec = dirSpec + fSpec + extension ;

		if ( new File(expectedFSpec).exists() ) {

			assemble("-l", optArgs) ;

			final boolean equal = compareFileContentIgnoreEOL(expectedFSpec, actualFSpec) ;

			if ( equal )
				assertTrue(equal) ;

			else {
				final String expected = FileUtils.readFileToString(new File(expectedFSpec), StandardCharsets.UTF_8) ;
				final String actual = FileUtils.readFileToString(new File(actualFSpec), StandardCharsets.UTF_8) ;

				assertEquals(expected, actual) ;
			}
		}
	}


	@Test
	public void assembleCrossReferenceTest() throws Exception {

		final String extension = ".xref" ;
		final String expectedFSpec = dirSpec + fSpec + ".expected" + extension ;
		final String actualFSpec = dirSpec + fSpec + extension ;

		if ( new File(expectedFSpec).exists() ) {

			assemble("-x", optArgs) ;

			final boolean equal = compareFileContentIgnoreEOL(expectedFSpec, actualFSpec) ;

			if ( equal )
				assertTrue(equal) ;

			else {
				final String expected = FileUtils.readFileToString(new File(expectedFSpec), StandardCharsets.UTF_8) ;
				final String actual = FileUtils.readFileToString(new File(actualFSpec), StandardCharsets.UTF_8) ;

				assertEquals(expected, actual) ;
			}
		}
	}


	public static boolean compareFileContentIgnoreEOL(final String file1, final String file2) throws IOException {
		return FileUtils.contentEqualsIgnoreEOL(new File(file1), new File(file2), StandardCharsets.UTF_8.displayName()) ;
	}
}
