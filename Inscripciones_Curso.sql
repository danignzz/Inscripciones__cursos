-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema inscripciones_curso
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema inscripciones_curso
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `inscripciones_curso` DEFAULT CHARACTER SET utf8 ;
USE `inscripciones_curso` ;

-- -----------------------------------------------------
-- Table `inscripciones_curso`.`estudiantes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `inscripciones_curso`.`estudiantes` (
  `id_estudiante` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `edad` INT NOT NULL,
  PRIMARY KEY (`id_estudiante`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `inscripciones_curso`.`cursos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `inscripciones_curso`.`cursos` (
  `id_curso` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `duracion` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_curso`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `inscripciones_curso`.`inscripciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `inscripciones_curso`.`inscripciones` (
  `estudiantes_id_estudiante` INT NOT NULL,
  `cursos_id_curso` INT NOT NULL,
  PRIMARY KEY (`estudiantes_id_estudiante`, `cursos_id_curso`),
  INDEX `fk_estudiantes_has_cursos_cursos1_idx` (`cursos_id_curso` ASC) VISIBLE,
  INDEX `fk_estudiantes_has_cursos_estudiantes_idx` (`estudiantes_id_estudiante` ASC) VISIBLE,
  CONSTRAINT `fk_estudiantes_has_cursos_estudiantes`
    FOREIGN KEY (`estudiantes_id_estudiante`)
    REFERENCES `inscripciones_curso`.`estudiantes` (`id_estudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_estudiantes_has_cursos_cursos1`
    FOREIGN KEY (`cursos_id_curso`)
    REFERENCES `inscripciones_curso`.`cursos` (`id_curso`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
