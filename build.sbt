lazy val root = (project in file("."))
  .settings(
    name := "agent-risking-ui-tests",
    version := "0.1.0",
    scalaVersion := "3.3.8",
    libraryDependencies ++= Dependencies.test,
    (Compile / compile) := ((Compile / compile) dependsOn (Compile / scalafmtSbtCheck, Compile / scalafmtCheckAll)).value,
    Test / testOptions ++= {
      sys.props.get("tags") match {
        case Some(tags) => Seq(Tests.Argument(TestFrameworks.ScalaTest, "-n", tags))
        case None       => Seq.empty
      }
    }
  )
