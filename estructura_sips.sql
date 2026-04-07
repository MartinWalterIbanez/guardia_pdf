-- DROP SCHEMA dbo;

CREATE SCHEMA dbo;
-- SIntegralH.dbo.CON_AgendaEstado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaEstado;

CREATE TABLE SIntegralH.dbo.CON_AgendaEstado (
	idAgendaEstado int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_AgendaEstado PRIMARY KEY (idAgendaEstado)
);


-- SIntegralH.dbo.CON_ConsultaOdontologia definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_ConsultaOdontologia;

CREATE TABLE SIntegralH.dbo.CON_ConsultaOdontologia (
	idConsultaOdontologia int IDENTITY(1,1) NOT NULL,
	idConsulta int NOT NULL,
	idNomenclador int NOT NULL,
	diente int DEFAULT 0 NOT NULL,
	caraM bit DEFAULT 0 NOT NULL,
	caraP bit DEFAULT 0 NOT NULL,
	caraD bit DEFAULT 0 NOT NULL,
	caraO bit DEFAULT 0 NOT NULL,
	caraV bit DEFAULT 0 NOT NULL,
	caraL bit NOT NULL,
	cantidad int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_CON_ConsultaOdontologia PRIMARY KEY (idConsultaOdontologia)
);


-- SIntegralH.dbo.CON_ConsultorioTipo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_ConsultorioTipo;

CREATE TABLE SIntegralH.dbo.CON_ConsultorioTipo (
	idTipoConsultorio int IDENTITY(1,1) NOT NULL,
	idEfector int DEFAULT 3 NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_ConsultorioTipo PRIMARY KEY (idTipoConsultorio)
);


-- SIntegralH.dbo.CON_Demanda definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Demanda;

CREATE TABLE SIntegralH.dbo.CON_Demanda (
	idDemanda int IDENTITY(1,1) NOT NULL,
	nombre varchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__CON_Dema__8CE9A8CE22AAF4ED PRIMARY KEY (idDemanda)
);


-- SIntegralH.dbo.CON_DemandaRechazada definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_DemandaRechazada;

CREATE TABLE SIntegralH.dbo.CON_DemandaRechazada (
	idDemandaRechazada int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPaciente int NOT NULL,
	idEspecialidad int NOT NULL,
	idMotivoRechazo int NOT NULL,
	observaciones varchar(5000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idTurnoResolucion int DEFAULT 0 NOT NULL,
	idUsuario int NOT NULL,
	fechaRegistro datetime NOT NULL,
	observacionLLamada nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_CON_DemandaRechazada PRIMARY KEY (idDemandaRechazada)
);


-- SIntegralH.dbo.CON_Equipo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Equipo;

CREATE TABLE SIntegralH.dbo.CON_Equipo (
	idEquipo int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_Equipo PRIMARY KEY (idEquipo)
);


-- SIntegralH.dbo.CON_LugarActividadGrupal definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_LugarActividadGrupal;

CREATE TABLE SIntegralH.dbo.CON_LugarActividadGrupal (
	idLugarActividadGrupal int IDENTITY(1,1) NOT NULL,
	nombre varchar(150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_LugarActividadGrupal PRIMARY KEY (idLugarActividadGrupal)
);


-- SIntegralH.dbo.CON_MotivoBaja definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_MotivoBaja;

CREATE TABLE SIntegralH.dbo.CON_MotivoBaja (
	idMotivoBaja int IDENTITY(1,1) NOT NULL,
	nombre varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL
);


-- SIntegralH.dbo.CON_MotivoInactivacionAgenda definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_MotivoInactivacionAgenda;

CREATE TABLE SIntegralH.dbo.CON_MotivoInactivacionAgenda (
	idMotivoInactivacion int IDENTITY(1,1) NOT NULL,
	descripcion nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_CON_MotivoInactivacionAgenda PRIMARY KEY (idMotivoInactivacion)
);


-- SIntegralH.dbo.CON_MotivosDeBloqueo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_MotivosDeBloqueo;

CREATE TABLE SIntegralH.dbo.CON_MotivosDeBloqueo (
	idMotivoBloqueo int IDENTITY(1,1) NOT NULL,
	descripcion nvarchar(40) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__CON_Moti__EA5AD1D02D5D8D8A PRIMARY KEY (idMotivoBloqueo)
);


-- SIntegralH.dbo.CON_MotivosRechazo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_MotivosRechazo;

CREATE TABLE SIntegralH.dbo.CON_MotivosRechazo (
	idMotivoRechazo int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_MotivosRechazo PRIMARY KEY (idMotivoRechazo)
);


-- SIntegralH.dbo.CON_NivelDeAbordaje definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_NivelDeAbordaje;

CREATE TABLE SIntegralH.dbo.CON_NivelDeAbordaje (
	idNivelDeAbordaje int IDENTITY(1,1) NOT NULL,
	nombre varchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__CON_Nive__E479466F1B09D325 PRIMARY KEY (idNivelDeAbordaje)
);


-- SIntegralH.dbo.CON_Tematica definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Tematica;

CREATE TABLE SIntegralH.dbo.CON_Tematica (
	idTematica int IDENTITY(1,1) NOT NULL,
	nombre varchar(150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_Tematica PRIMARY KEY (idTematica)
);


-- SIntegralH.dbo.CON_TiempoInsumido definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TiempoInsumido;

CREATE TABLE SIntegralH.dbo.CON_TiempoInsumido (
	idTiempoInsumido int IDENTITY(1,1) NOT NULL,
	nombre varchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__CON_Tiem__1D21FAF7267B85D1 PRIMARY KEY (idTiempoInsumido)
);


-- SIntegralH.dbo.CON_TipoActividadGrupal definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TipoActividadGrupal;

CREATE TABLE SIntegralH.dbo.CON_TipoActividadGrupal (
	idTipoActividadGrupal int IDENTITY(1,1) NOT NULL,
	nombre varchar(150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_CON_TipoActividad PRIMARY KEY (idTipoActividadGrupal)
);


-- SIntegralH.dbo.CON_TipoDePrestacionSaludMental definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TipoDePrestacionSaludMental;

CREATE TABLE SIntegralH.dbo.CON_TipoDePrestacionSaludMental (
	idTipoPrestacion int IDENTITY(1,1) NOT NULL,
	nombre varchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__CON_Tipo__90A72F681EDA6409 PRIMARY KEY (idTipoPrestacion)
);


-- SIntegralH.dbo.CON_TipoPrestacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TipoPrestacion;

CREATE TABLE SIntegralH.dbo.CON_TipoPrestacion (
	idTipoPrestacion int IDENTITY(1,1) NOT NULL,
	nombre varchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_CON_TipoPrestacion PRIMARY KEY (idTipoPrestacion)
);


-- SIntegralH.dbo.CON_TurnoEstado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoEstado;

CREATE TABLE SIntegralH.dbo.CON_TurnoEstado (
	idTurnoEstado int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Accion nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	imagenComando nvarchar(150) COLLATE Modern_Spanish_CI_AS DEFAULT ' ' NOT NULL,
	nombreComando nvarchar(150) COLLATE Modern_Spanish_CI_AS DEFAULT ' ' NOT NULL,
	CONSTRAINT PK_CON_TurnoEstado PRIMARY KEY (idTurnoEstado)
);


-- SIntegralH.dbo.Guardia_Antecedentes definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Antecedentes;

CREATE TABLE SIntegralH.dbo.Guardia_Antecedentes (
	id int NOT NULL,
	asma bit NULL,
	asmaText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	irc bit NULL,
	ircText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	cirugias bit NULL,
	cirugiasText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	hta bit NULL,
	htaText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	infectologicas bit NULL,
	infectologicasText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	alergias bit NULL,
	alergiasText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	adicciones bit NULL,
	adiccionesText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	convulsiones bit NULL,
	convulsionesText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	epoc bit NULL,
	epocText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	cardiopatia bit NULL,
	cardiopatiaText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	neoplasias bit NULL,
	neoplasiasText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	traumatismos bit NULL,
	traumatismosText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	vacunas bit NULL,
	vacunasText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	endocrinologia bit NULL,
	endocrinologiaText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	respiratorios bit NULL,
	respiratoriosText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	inmunodeficiencia bit NULL,
	inmunodeficienciaText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	retrasoMaduativo bit NULL,
	retrasoMadurativoText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	malformaciones bit NULL,
	malformacionesText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	alteracionesSistemaNervioso bit NULL,
	alteracionesSistemaNerviosoText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	otras bit NULL,
	otrasText varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Guardia_Antecedentes PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_C2 definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_C2;

CREATE TABLE SIntegralH.dbo.Guardia_C2 (
	id int IDENTITY(1,1) NOT NULL,
	idRegistroGuardia int NOT NULL,
	idEfector int NULL,
	idC2 int NOT NULL,
	sospecha bit NOT NULL,
	fecha datetime NULL,
	auditUser int NOT NULL,
	CONSTRAINT PK_C2_registros PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Medicos_Funciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Medicos_Funciones;

CREATE TABLE SIntegralH.dbo.Guardia_Medicos_Funciones (
	idMedico int NOT NULL,
	idFuncion varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_Medicos_Funciones PRIMARY KEY (idMedico)
);


-- SIntegralH.dbo.Guardia_Medicos_TiposFunciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Medicos_TiposFunciones;

CREATE TABLE SIntegralH.dbo.Guardia_Medicos_TiposFunciones (
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion varchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL
);


-- SIntegralH.dbo.Guardia_Medicos_registroIngreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Medicos_registroIngreso;

CREATE TABLE SIntegralH.dbo.Guardia_Medicos_registroIngreso (
	id int IDENTITY(1,1) NOT NULL,
	id_user int NOT NULL,
	id_medico int NOT NULL,
	fechaCreacion datetime NOT NULL,
	fechaDesde datetime NOT NULL,
	fechaHasta datetime NOT NULL,
	fechaRecordatorio datetime NOT NULL,
	fueImpresa bit NOT NULL,
	jobCreateMessage bit NOT NULL,
	id_vistaReceive int NULL,
	CONSTRAINT PK_Guardia_Medicos_registroIngreso PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Mensajes definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Mensajes;

CREATE TABLE SIntegralH.dbo.Guardia_Mensajes (
	id int IDENTITY(1,1) NOT NULL,
	id_userSend int NULL,
	id_userReceive int NULL,
	id_vistaReceive int NULL,
	id_tipo int NOT NULL,
	[data] varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	readed bit NULL,
	fecha datetime NOT NULL,
	id_userReaded int NULL,
	fechaReaded datetime NULL,
	CONSTRAINT PK_Guardia_mensajes PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Practicas_Clases definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Practicas_Clases;

CREATE TABLE SIntegralH.dbo.Guardia_Practicas_Clases (
	id int IDENTITY(1,1) NOT NULL,
	nombre varchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_Registros_TiposPracticas_Clases PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Practicas_Estados definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Practicas_Estados;

CREATE TABLE SIntegralH.dbo.Guardia_Practicas_Estados (
	id int NOT NULL,
	descripcion varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_Practicas_Estados PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Practicas_Prioridades definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Practicas_Prioridades;

CREATE TABLE SIntegralH.dbo.Guardia_Practicas_Prioridades (
	id int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_Practicas_Prioridades PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Prescripciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Prescripciones;

CREATE TABLE SIntegralH.dbo.Guardia_Prescripciones (
	id int IDENTITY(1,1) NOT NULL,
	id_Registro int NOT NULL,
	idEfector int NULL,
	isPrescMedica bit NULL,
	prescripcion varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	observacion varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	isTerminada bit NULL,
	fecha datetime NULL,
	fechaRealizada datetime NULL,
	audit_user_Medico int NULL,
	audit_user_enfermeria int NULL,
	CONSTRAINT PK_Guardia_Prescripciones PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Registros_Clasificaciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Clasificaciones;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Clasificaciones (
	id int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_Registros_Clasificaciones PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Registros_Diagnosticos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Diagnosticos;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Diagnosticos (
	id int IDENTITY(1,1) NOT NULL,
	idRegistroGuardia int NOT NULL,
	idEfector int NULL,
	audit_user int NOT NULL,
	tipoAnotacion int NOT NULL,
	Observacion varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	fecha datetime NULL,
	CONSTRAINT PK_Guardia_Registros_Diagnosticos PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Registros_Historial definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Historial;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Historial (
	registro int NOT NULL,
	fecha datetime NOT NULL,
	usuario int NOT NULL,
	operacion char(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion varchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	datos varchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL
);


-- SIntegralH.dbo.Guardia_Registros_MedicosResponsables definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_MedicosResponsables;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_MedicosResponsables (
	id int IDENTITY(1,1) NOT NULL,
	idRegistroGuardia int NOT NULL,
	idMedico int NOT NULL,
	fecha datetime NOT NULL,
	audit_user int NOT NULL,
	CONSTRAINT PK_Guardia_Registros_MedicosResponsables PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Registros_Practicas definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Practicas;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Practicas (
	id int IDENTITY(1,1) NOT NULL,
	idRegistroGuardia int NOT NULL,
	idEfector int NULL,
	fecha datetime NOT NULL,
	idTipoPractica int NOT NULL,
	idPrioridad int NOT NULL,
	idEstado int NOT NULL,
	observaciones varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	url varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	auditUser int NULL,
	CONSTRAINT PK_Guardia_Registros_Practicas PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Registros_Practicas_Laboratorio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Practicas_Laboratorio;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Practicas_Laboratorio (
	idPractica int NOT NULL,
	hematocrito bit NOT NULL,
	hemoglobina bit NOT NULL,
	formulaLeucocitaria bit NOT NULL,
	plaquetas bit NOT NULL,
	urea bit NOT NULL,
	creatinina bit NOT NULL,
	glucosa bit NOT NULL,
	lactato bit NOT NULL,
	got bit NOT NULL,
	amilasa bit NOT NULL,
	hiv bit NOT NULL,
	ck_ckmb bit NOT NULL,
	cloro bit NOT NULL,
	ionograma bit NOT NULL,
	gasesSangre bit NOT NULL,
	calcioIonico bit NOT NULL,
	proteinas bit NOT NULL,
	sedimentoOrina bit NOT NULL,
	bilirrubina bit NOT NULL,
	tiempoProtrombina bit NOT NULL,
	kptt bit NOT NULL,
	gpt bit NOT NULL,
	vdrl bit NOT NULL,
	ldh bit NOT NULL,
	CONSTRAINT PK_Guardia_Registros_Practicas_Laboratorio PRIMARY KEY (idPractica)
);


-- SIntegralH.dbo.Guardia_TipoPracticas definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_TipoPracticas;

CREATE TABLE SIntegralH.dbo.Guardia_TipoPracticas (
	id int NOT NULL,
	idPadre int NULL,
	clase int NULL,
	nombre varchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	urlIcono varchar(200) COLLATE Modern_Spanish_CI_AS NULL,
	vinculadoPrestaciones bit NULL,
	advertencia varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Guardia_TipoPracticas PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_TiposEgresos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_TiposEgresos;

CREATE TABLE SIntegralH.dbo.Guardia_TiposEgresos (
	id int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	tipoUbicacionRequerida int NULL,
	subTipoUbicacionRequerida int NULL,
	CONSTRAINT PK_Guardia_TiposEgresos PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_TiposIngreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_TiposIngreso;

CREATE TABLE SIntegralH.dbo.Guardia_TiposIngreso (
	id int IDENTITY(1,1) NOT NULL,
	nombre varchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_TiposIngreso PRIMARY KEY (id)
);


-- SIntegralH.dbo.Guardia_Turnero definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Turnero;

CREATE TABLE SIntegralH.dbo.Guardia_Turnero (
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	valorInt int NULL,
	valorString nchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Guardia_Turnero PRIMARY KEY (nombre)
);


-- SIntegralH.dbo.INT_CausaExterna definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_CausaExterna;

CREATE TABLE SIntegralH.dbo.INT_CausaExterna (
	idCausaExterna int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_CausaExterna PRIMARY KEY (idCausaExterna)
);


-- SIntegralH.dbo.INT_Censo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_Censo;

CREATE TABLE SIntegralH.dbo.INT_Censo (
	idCenso int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	fecha datetime NOT NULL,
	idServicio int NOT NULL,
	existenciaCeroHoras int NOT NULL,
	ingresos int NOT NULL,
	paseDe int NOT NULL,
	egresoVivo int NOT NULL,
	egresoDefuncion int NOT NULL,
	paseA int NOT NULL,
	existencia24Horas int NOT NULL,
	ingresoEgresoDia int NOT NULL,
	pacientesDia int NOT NULL,
	camasDisponibles int NOT NULL,
	bloqueos int DEFAULT 0 NOT NULL,
	diasEstada int NULL,
	CONSTRAINT PK_INT_Censo PRIMARY KEY (idCenso)
);


-- SIntegralH.dbo.INT_CensoDetalle definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_CensoDetalle;

CREATE TABLE SIntegralH.dbo.INT_CensoDetalle (
	idCensoDetalle int IDENTITY(1,1) NOT NULL,
	idServicio int NOT NULL,
	fecha datetime NOT NULL,
	idPaciente int NOT NULL,
	idHabitacion int NOT NULL,
	idCama int NOT NULL,
	movimiento varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	tipoEgreso varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	paseDe varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	paseA varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	observaciones varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	fechaDesde datetime NULL,
	diasEstada int NULL,
	CONSTRAINT PK_INT_CensoDetalle PRIMARY KEY (idCensoDetalle)
);


-- SIntegralH.dbo.INT_LugarCausaExterna definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_LugarCausaExterna;

CREATE TABLE SIntegralH.dbo.INT_LugarCausaExterna (
	idLugarCausaExterna int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_LugarCausaExterna PRIMARY KEY (idLugarCausaExterna)
);


-- SIntegralH.dbo.INT_MotivoBloqueo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_MotivoBloqueo;

CREATE TABLE SIntegralH.dbo.INT_MotivoBloqueo (
	idMotivoBloqueo int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_MotivoBloqueo PRIMARY KEY (idMotivoBloqueo)
);


-- SIntegralH.dbo.INT_NivelDeInstruccion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_NivelDeInstruccion;

CREATE TABLE SIntegralH.dbo.INT_NivelDeInstruccion (
	idNivelInstruccion int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__INT_Nive__7CD249D24475FD0C PRIMARY KEY (idNivelInstruccion)
);


-- SIntegralH.dbo.INT_Piso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_Piso;

CREATE TABLE SIntegralH.dbo.INT_Piso (
	idPiso int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_INT_Piso PRIMARY KEY (idPiso)
);


-- SIntegralH.dbo.INT_PrestamoCama definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_PrestamoCama;

CREATE TABLE SIntegralH.dbo.INT_PrestamoCama (
	idPrestamoCama int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idCama int NOT NULL,
	idServicioCamaPrestada int NOT NULL,
	fechaDesde datetime NOT NULL,
	fechaHasta datetime NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_INT_PrestamoCama PRIMARY KEY (idPrestamoCama)
);


-- SIntegralH.dbo.INT_ProcedimientoQuirurjico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_ProcedimientoQuirurjico;

CREATE TABLE SIntegralH.dbo.INT_ProcedimientoQuirurjico (
	idProcedimientoQuirurjico int NOT NULL,
	codigo int NOT NULL,
	nombre nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	capitulo nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_ProcedimientoQuirurjico02 PRIMARY KEY (idProcedimientoQuirurjico)
);


-- SIntegralH.dbo.INT_ProcedimientoQuirurjico_old definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_ProcedimientoQuirurjico_old;

CREATE TABLE SIntegralH.dbo.INT_ProcedimientoQuirurjico_old (
	idProcedimientoQuirurjico int NOT NULL,
	codigo int NOT NULL,
	nombre nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	capitulo nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_ProcedimientoQuirurjico2 PRIMARY KEY (idProcedimientoQuirurjico)
);


-- SIntegralH.dbo.INT_SituacionLaboral definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_SituacionLaboral;

CREATE TABLE SIntegralH.dbo.INT_SituacionLaboral (
	idSituacionLaboral int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(60) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK__INT_Situ__508E34F13EBD23B6 PRIMARY KEY (idSituacionLaboral)
);


-- SIntegralH.dbo.INT_TipoCama definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_TipoCama;

CREATE TABLE SIntegralH.dbo.INT_TipoCama (
	idTipoCama int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_INT_TipoCama PRIMARY KEY (idTipoCama)
);


-- SIntegralH.dbo.INT_TipoEgreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_TipoEgreso;

CREATE TABLE SIntegralH.dbo.INT_TipoEgreso (
	idTipoEgreso int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_TipoEgreso PRIMARY KEY (idTipoEgreso)
);


-- SIntegralH.dbo.INT_TipoIngreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_TipoIngreso;

CREATE TABLE SIntegralH.dbo.INT_TipoIngreso (
	idTipoIngreso int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_INT_TipoIngreso PRIMARY KEY (idTipoIngreso)
);


-- SIntegralH.dbo.INT_TipoMovimiento definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_TipoMovimiento;

CREATE TABLE SIntegralH.dbo.INT_TipoMovimiento (
	idTipoMovimiento int NOT NULL,
	nombreTipoMovimiento varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL
);


-- SIntegralH.dbo.LAB_Agenda definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Agenda;

CREATE TABLE SIntegralH.dbo.LAB_Agenda (
	idAgenda int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idTipoServicio int NOT NULL,
	fechaDesde datetime NOT NULL,
	fechaHasta datetime NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	idItem int DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_Agenda PRIMARY KEY (idAgenda)
);


-- SIntegralH.dbo.LAB_AgendaDia definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_AgendaDia;

CREATE TABLE SIntegralH.dbo.LAB_AgendaDia (
	idAgendaDia int IDENTITY(1,1) NOT NULL,
	idAgenda int NOT NULL,
	idEfector int NOT NULL,
	dia int NOT NULL,
	limiteTurnos int NOT NULL,
	horaDesde nvarchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	horaHasta nvarchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	tipoTurno int DEFAULT 0 NOT NULL,
	frecuencia int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_AgendaDia PRIMARY KEY (idAgendaDia)
);


-- SIntegralH.dbo.LAB_Antibiograma definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Antibiograma;

CREATE TABLE SIntegralH.dbo.LAB_Antibiograma (
	idAntibiograma int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idProtocolo int NOT NULL,
	idGermen int NOT NULL,
	idAntibiotico int NOT NULL,
	resultado varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	fechaValida datetime DEFAULT '19000101' NOT NULL,
	idItem int DEFAULT '0' NOT NULL,
	idMetodologia int DEFAULT '0' NOT NULL,
	idUsuarioValida int DEFAULT '0' NOT NULL,
	valor varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	numeroAislamiento int DEFAULT '1' NOT NULL,
	validaValor bit DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_Antibiograma PRIMARY KEY (idAntibiograma)
);


-- SIntegralH.dbo.LAB_Antibiotico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Antibiotico;

CREATE TABLE SIntegralH.dbo.LAB_Antibiotico (
	idAntibiotico int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombreCorto varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion varchar(250) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_Antibiotico PRIMARY KEY (idAntibiotico)
);


-- SIntegralH.dbo.LAB_Area definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Area;

CREATE TABLE SIntegralH.dbo.LAB_Area (
	idArea int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoServicio int NOT NULL,
	ordenImpresion int DEFAULT 0 NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	imprimeCodigoBarra bit DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_Area PRIMARY KEY (idArea)
);


-- SIntegralH.dbo.LAB_AuditoriaProtocolo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_AuditoriaProtocolo;

CREATE TABLE SIntegralH.dbo.LAB_AuditoriaProtocolo (
	idAuditoriaProtocolo int IDENTITY(1,1) NOT NULL,
	idProtocolo int NOT NULL,
	fecha datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	hora nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	accion nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	analisis nvarchar(400) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	valor nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	valorAnterior nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idUsuario int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_Auditoria PRIMARY KEY (idAuditoriaProtocolo)
);


-- SIntegralH.dbo.LAB_CalendarioEntrega definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_CalendarioEntrega;

CREATE TABLE SIntegralH.dbo.LAB_CalendarioEntrega (
	idCalendarioEntrega int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	dia int NOT NULL,
	CONSTRAINT PK_LAB_CalendarioEntrega PRIMARY KEY (idCalendarioEntrega)
);


-- SIntegralH.dbo.LAB_CobasC311 definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_CobasC311;

CREATE TABLE SIntegralH.dbo.LAB_CobasC311 (
	id int IDENTITY(1,1) NOT NULL,
	itemCobas nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idItemCobas int NOT NULL,
	idItemSil int NOT NULL,
	tipoMuestra nvarchar(20) COLLATE Modern_Spanish_CI_AS NOT NULL,
	prefijo nchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	habilitado bit NOT NULL,
	codigoSil nvarchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_LAB_CobasC311 PRIMARY KEY (id)
);


-- SIntegralH.dbo.LAB_CobasC311Determinaciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_CobasC311Determinaciones;

CREATE TABLE SIntegralH.dbo.LAB_CobasC311Determinaciones (
	id int IDENTITY(1,1) NOT NULL,
	test varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigo int NOT NULL,
	codigoHost varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_LAB_CobasC311Analisis PRIMARY KEY (id)
);


-- SIntegralH.dbo.LAB_Configuracion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Configuracion;

CREATE TABLE SIntegralH.dbo.LAB_Configuracion (
	idConfiguracion int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nivel int NOT NULL,
	rutaLogo nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	encabezadoLinea1 nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	encabezadoLinea2 nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	encabezadoLinea3 nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombreImpresora nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	principalTurno bit DEFAULT 1 NOT NULL,
	principalRecepcion bit DEFAULT 1 NOT NULL,
	principalImpresionHT bit DEFAULT 1 NOT NULL,
	principalCargaResultados bit DEFAULT 1 NOT NULL,
	principalValidacion bit DEFAULT 1 NOT NULL,
	principalImpresionResultados bit DEFAULT 1 NOT NULL,
	principalUrgencias bit DEFAULT 1 NOT NULL,
	principalResultados bit DEFAULT 1 NOT NULL,
	imprimirFechaHora bit DEFAULT 0 NOT NULL,
	tipoNumeracionProtocolo int DEFAULT 0 NOT NULL,
	utilizaNumeroEliminado bit DEFAULT 1 NOT NULL,
	nroProtocolo int NOT NULL,
	tipoCalculoDiasRetiro int DEFAULT 0 NOT NULL,
	diasRetiro int NOT NULL,
	generaComprobanteProtocolo bit NOT NULL,
	recordarOrigenProtocolo bit DEFAULT 0 NOT NULL,
	recordarSectorProtocolo bit DEFAULT 0 NOT NULL,
	cantidadProtocolosPorPagina int DEFAULT 50 NOT NULL,
	modificarProtocoloTerminado bit DEFAULT 1 NOT NULL,
	eliminarProtocoloTerminado bit DEFAULT 1 NOT NULL,
	turno bit NOT NULL,
	generaComprobanteTurno bit NOT NULL,
	tipoListaProtocolo int DEFAULT 0 NOT NULL,
	tipoHojaTrabajo int DEFAULT 0 NOT NULL,
	tipoCargaResultado int DEFAULT 0 NOT NULL,
	ordenCargaResultado bit DEFAULT 0 NOT NULL,
	aplicarFormulaDefecto bit DEFAULT 0 NOT NULL,
	tipoImpresionResultado bit DEFAULT 1 NOT NULL,
	tipoHojaImpresionResultado varchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT 'A4' NOT NULL,
	resultadoFNacimiento bit DEFAULT 1 NOT NULL,
	resultadoEdad bit DEFAULT 1 NOT NULL,
	resultadoSexo bit DEFAULT 1 NOT NULL,
	resultadoDNI bit DEFAULT 1 NOT NULL,
	resultadoHC bit DEFAULT 0 NOT NULL,
	resultadoDomicilio bit DEFAULT 1 NOT NULL,
	resultadoImprimePie bit DEFAULT 0 NOT NULL,
	resultadoNumeroRegistro bit DEFAULT 1 NOT NULL,
	resultadoFechaEntrega bit DEFAULT 1 NOT NULL,
	resultadoSector bit DEFAULT 1 NOT NULL,
	resultadoSolicitante bit DEFAULT 1 NOT NULL,
	resultadoOrigen bit DEFAULT 1 NOT NULL,
	resultadoPrioridad bit DEFAULT 1 NOT NULL,
	idOrigenUrgencia int DEFAULT 0 NOT NULL,
	idSectorUrgencia int DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	ordenImpresionLaboratorio bit DEFAULT 0 NOT NULL,
	ordenImpresionMicrobiologia bit DEFAULT 0 NOT NULL,
	autenticaValidacion bit DEFAULT '0' NOT NULL,
	encabezadoLinea1Microbiologia nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	encabezadoLinea2Microbiologia nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	encabezadoLinea3Microbiologia nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	firmaElectronicaLaboratorio int DEFAULT '0' NOT NULL,
	firmaElectronicaMicrobiologia int DEFAULT '0' NOT NULL,
	generaComprobanteProtocoloMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoDNIMicrobiologia bit DEFAULT '1' NOT NULL,
	resultadoDomicilioMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoEdadMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoFechaEntregaMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoFNacimientoMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoHCMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoNumeroRegistroMicrobiologia bit DEFAULT '0' NOT NULL,
	resultadoOrigenMicrobiologia bit DEFAULT '1' NOT NULL,
	resultadoPrioridadMicrobiologia bit DEFAULT '1' NOT NULL,
	resultadoSectorMicrobiologia bit DEFAULT '1' NOT NULL,
	resultadoSexoMicrobiologia bit DEFAULT '1' NOT NULL,
	resultadoSolicitanteMicrobiologia bit DEFAULT '1' NOT NULL,
	textoAdicionalComprobanteProtocolo varchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	textoAdicionalComprobanteProtocoloMicrobiologia varchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	tipoHojaImpresionResultadoMicrobiologia varchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT 'A4' NOT NULL,
	tipoImpresionResultadoMicrobiologia bit DEFAULT '0' NOT NULL,
	peticionElectronica bit DEFAULT '0' NOT NULL,
	smsCancelaTurno bit DEFAULT '0' NOT NULL,
	valorDefectoFechaOrden int NULL,
	valorDefectoFechaTomaMuestra int NULL,
	CONSTRAINT PK_LAB_Configuracion PRIMARY KEY (idConfiguracion)
);


-- SIntegralH.dbo.LAB_ConfiguracionCodigoBarra definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ConfiguracionCodigoBarra;

CREATE TABLE SIntegralH.dbo.LAB_ConfiguracionCodigoBarra (
	idConfiguracionCodigoBarra int IDENTITY(1,1) NOT NULL,
	idTipoServicio int NOT NULL,
	habilitado bit DEFAULT 0 NOT NULL,
	fuente varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	protocoloFecha bit DEFAULT 0 NOT NULL,
	protocoloOrigen bit DEFAULT 0 NOT NULL,
	protocoloSector bit DEFAULT 0 NOT NULL,
	protocoloNumeroOrigen bit DEFAULT 0 NOT NULL,
	pacienteNumeroDocumento bit DEFAULT 0 NOT NULL,
	pacienteApellido bit DEFAULT 0 NOT NULL,
	pacienteSexo bit DEFAULT 0 NOT NULL,
	pacienteEdad bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_ConfiguracionCodigoBarra PRIMARY KEY (idConfiguracionCodigoBarra)
);


-- SIntegralH.dbo.LAB_Derivacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Derivacion;

CREATE TABLE SIntegralH.dbo.LAB_Derivacion (
	idDerivacion int IDENTITY(1,1) NOT NULL,
	idDetalleProtocolo int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	estado int DEFAULT 0 NOT NULL,
	observacion nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	resultado nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idUsuarioResultado int DEFAULT 0 NOT NULL,
	fechaResultado datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_Derivacion PRIMARY KEY (idDerivacion)
);


-- SIntegralH.dbo.LAB_DetalleHojaTrabajo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_DetalleHojaTrabajo;

CREATE TABLE SIntegralH.dbo.LAB_DetalleHojaTrabajo (
	idDetalleHojaTrabajo int IDENTITY(1,1) NOT NULL,
	idHojaTrabajo int NOT NULL,
	idEfector int NOT NULL,
	idItem int NOT NULL,
	textoImprimir nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_LAB_DetalleHojaTrabajo PRIMARY KEY (idDetalleHojaTrabajo)
);


-- SIntegralH.dbo.LAB_DetalleIncidenciaRecepcion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_DetalleIncidenciaRecepcion;

CREATE TABLE SIntegralH.dbo.LAB_DetalleIncidenciaRecepcion (
	idDetalleIncidenciaRecepcion int IDENTITY(1,1) NOT NULL,
	idIndicenciaRecepcion int NOT NULL,
	idIncidenciaCalidad int NOT NULL,
	CONSTRAINT PK_LAB_DetalleIncidenciaRecepcion PRIMARY KEY (idDetalleIncidenciaRecepcion)
);


-- SIntegralH.dbo.LAB_DetallePerfilAntibiotico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_DetallePerfilAntibiotico;

CREATE TABLE SIntegralH.dbo.LAB_DetallePerfilAntibiotico (
	idDetallePerfilAntibiotico int IDENTITY(1,1) NOT NULL,
	idPerfilAntibiotico int NOT NULL,
	idAntibiotico int NOT NULL,
	CONSTRAINT PK_LAB_DetallePerfilAntibiotico PRIMARY KEY (idDetallePerfilAntibiotico)
);


-- SIntegralH.dbo.LAB_DetalleProtocolo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_DetalleProtocolo;

CREATE TABLE SIntegralH.dbo.LAB_DetalleProtocolo (
	idDetalleProtocolo int IDENTITY(1,1) NOT NULL,
	idProtocolo int NOT NULL,
	idEfector int NOT NULL,
	idItem int NOT NULL,
	idSubItem int DEFAULT 0 NOT NULL,
	trajoMuestra nvarchar(2) COLLATE Modern_Spanish_CI_AS NOT NULL,
	resultadoCar nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	resultadoNum decimal(18,4) NOT NULL,
	unidadMedida nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	metodo nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	valorReferencia nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	codigoObservaciones nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	observaciones nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	conResultado bit DEFAULT 0 NOT NULL,
	idUsuarioResultado int NOT NULL,
	fechaResultado datetime NOT NULL,
	idUsuarioValida int NOT NULL,
	fechaValida datetime NOT NULL,
	idUsuarioControl int DEFAULT 0 NOT NULL,
	fechaControl datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioImpresion int DEFAULT 0 NOT NULL,
	fechaImpresion datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	enviado int DEFAULT 0 NOT NULL,
	idUsuarioEnvio int DEFAULT 0 NOT NULL,
	fechaEnvio datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioObservacion int DEFAULT 0 NOT NULL,
	fechaObservacion datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioValidaObservacion int DEFAULT 0 NOT NULL,
	fechaValidaObservacion datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	formatoValida int DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_DetalleProtocolo PRIMARY KEY (idDetalleProtocolo)
);
 CREATE NONCLUSTERED INDEX IDX_idprotocolo ON SIntegralH.dbo.LAB_DetalleProtocolo (  idProtocolo ASC  )  
	 INCLUDE ( idSubItem ) 
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.LAB_DetalleRutina definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_DetalleRutina;

CREATE TABLE SIntegralH.dbo.LAB_DetalleRutina (
	idDetalleRutina int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idRutina int NOT NULL,
	idItem int NOT NULL,
	CONSTRAINT PK_LAB_DetalleRutina PRIMARY KEY (idDetalleRutina)
);


-- SIntegralH.dbo.LAB_Formula definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Formula;

CREATE TABLE SIntegralH.dbo.LAB_Formula (
	idFormula int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idItem int NOT NULL,
	formula nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	operacion int DEFAULT 0 NOT NULL,
	formulaControl nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	condicionSexo varchar(1) COLLATE Modern_Spanish_CI_AS DEFAULT 'I' NOT NULL,
	condicionEdadDesde int DEFAULT 0 NOT NULL,
	condicionEdadHasta int DEFAULT 0 NOT NULL,
	condicionUnidadEdad int DEFAULT -1 NOT NULL,
	idTipoFormula int DEFAULT 1 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_Formula PRIMARY KEY (idFormula)
);


-- SIntegralH.dbo.LAB_Germen definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Germen;

CREATE TABLE SIntegralH.dbo.LAB_Germen (
	idGermen int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre varchar(250) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	codigo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_LAB_Germen PRIMARY KEY (idGermen)
);


-- SIntegralH.dbo.LAB_HojaTrabajo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_HojaTrabajo;

CREATE TABLE SIntegralH.dbo.LAB_HojaTrabajo (
	idHojaTrabajo int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idArea int NOT NULL,
	codigo nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	responsable nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	formato int DEFAULT 0 NOT NULL,
	tipoHoja bit DEFAULT 0 NOT NULL,
	formatoAncho int DEFAULT 0 NOT NULL,
	imprimirPrioridad bit DEFAULT 0 NOT NULL,
	imprimirOrigen bit DEFAULT 0 NOT NULL,
	imprimirApellidoNombre bit DEFAULT 0 NOT NULL,
	imprimirEdad bit DEFAULT 0 NOT NULL,
	imprimirSexo bit DEFAULT 0 NOT NULL,
	imprimirAntecedente bit DEFAULT 0 NOT NULL,
	imprimirFechaHora bit DEFAULT 1 NOT NULL,
	textoInferiorDerecha nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	textoInferiorIzquierda nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	cantidadLineaAdicional int DEFAULT 0 NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	imprimirCorrelativo bit DEFAULT '0' NOT NULL,
	imprimirMedico bit DEFAULT '0' NOT NULL,
	idUltimoProtocoloListado int DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_HojaTrabajo PRIMARY KEY (idHojaTrabajo)
);


-- SIntegralH.dbo.LAB_Impresora definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Impresora;

CREATE TABLE SIntegralH.dbo.LAB_Impresora (
	idImpresora int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int DEFAULT 0 NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_Impresora PRIMARY KEY (idImpresora)
);


-- SIntegralH.dbo.LAB_IncidenciaCalidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_IncidenciaCalidad;

CREATE TABLE SIntegralH.dbo.LAB_IncidenciaCalidad (
	idIncidenciaCalidad int IDENTITY(1,1) NOT NULL,
	nombre varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion varchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoIncidencia int NOT NULL,
	idIncidenciaSuperior int NOT NULL,
	baja bit NOT NULL,
	CONSTRAINT PK_LAB_IncidenciaCalidad PRIMARY KEY (idIncidenciaCalidad)
);


-- SIntegralH.dbo.LAB_IndicenciaRecepcion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_IndicenciaRecepcion;

CREATE TABLE SIntegralH.dbo.LAB_IndicenciaRecepcion (
	idIndicenciaRecepcion int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idUsuario int NOT NULL,
	fecha datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	fechaRegistro datetime DEFAULT '01/01/1900' NOT NULL,
	idEfectorOrigen int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_IndicenciaRecepcion PRIMARY KEY (idIndicenciaRecepcion)
);


-- SIntegralH.dbo.LAB_Item definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Item;

CREATE TABLE SIntegralH.dbo.LAB_Item (
	idItem int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	codigo nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	tipo nvarchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	ordenImpresion int DEFAULT 0 NOT NULL,
	requiereMuestra nvarchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idArea int NOT NULL,
	idEfectorDerivacion int NOT NULL,
	idUnidadMedida int NOT NULL,
	idCategoria int DEFAULT 0 NOT NULL,
	idTipoResultado int DEFAULT 0 NOT NULL,
	formatoDecimal int DEFAULT 2 NOT NULL,
	valorMinimo decimal(18,4) DEFAULT -1 NOT NULL,
	valorMaximo decimal(18,4) DEFAULT -1 NOT NULL,
	idItemReferencia int DEFAULT 0 NOT NULL,
	duracion int DEFAULT 1 NOT NULL,
	disponible bit DEFAULT 1 NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	codigoNomenclador nvarchar(255) COLLATE Modern_Spanish_CI_AS DEFAULT ' ' NOT NULL,
	idResultadoPorDefecto int DEFAULT 0 NOT NULL,
	resultadoDefecto nvarchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	codificaHiv bit DEFAULT 0 NOT NULL,
	multiplicador int DEFAULT 1 NOT NULL,
	isScreeening bit DEFAULT '1' NOT NULL,
	limiteTurnosDia int DEFAULT '0' NOT NULL,
	etiquetaAdicional bit DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_Item PRIMARY KEY (idItem)
);


-- SIntegralH.dbo.LAB_ItemRecomendacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ItemRecomendacion;

CREATE TABLE SIntegralH.dbo.LAB_ItemRecomendacion (
	idItemRecomendacion int IDENTITY(1,1) NOT NULL,
	idItem int NOT NULL,
	idRecomendacion int NOT NULL,
	CONSTRAINT PK_LAB_ItemRecomendacion PRIMARY KEY (idItemRecomendacion)
);


-- SIntegralH.dbo.LAB_LogAcceso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_LogAcceso;

CREATE TABLE SIntegralH.dbo.LAB_LogAcceso (
	idLogAcceso int IDENTITY(1,1) NOT NULL,
	idUsuario int NOT NULL,
	fecha datetime NOT NULL,
	CONSTRAINT PK_LAB_LogAcceso PRIMARY KEY (idLogAcceso)
);


-- SIntegralH.dbo.LAB_Mensaje definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Mensaje;

CREATE TABLE SIntegralH.dbo.LAB_Mensaje (
	idMensaje int IDENTITY(1,1) NOT NULL,
	remitente varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	destinatario varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	mensaje varchar(4000) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int DEFAULT 2 NOT NULL,
	fechaHoraRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_Mensaje PRIMARY KEY (idMensaje)
);


-- SIntegralH.dbo.LAB_Metodo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Metodo;

CREATE TABLE SIntegralH.dbo.LAB_Metodo (
	idMetodo int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_Metodo PRIMARY KEY (idMetodo)
);


-- SIntegralH.dbo.LAB_MetrolabItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_MetrolabItem;

CREATE TABLE SIntegralH.dbo.LAB_MetrolabItem (
	idMetrolabItem int IDENTITY(1,1) NOT NULL,
	idMetrolab varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idItem int NOT NULL,
	prefijo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	habilitado bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_Metrolab2300PlusItem PRIMARY KEY (idMetrolabItem)
);


-- SIntegralH.dbo.LAB_MindrayItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_MindrayItem;

CREATE TABLE SIntegralH.dbo.LAB_MindrayItem (
	idMindrayItem int IDENTITY(1,1) NOT NULL,
	idMindray int NOT NULL,
	idItem int NOT NULL,
	tipoMuestra varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	prefijo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	habilitado bit DEFAULT 1 NOT NULL,
	CONSTRAINT PK_LAB_MindrayItem PRIMARY KEY (idMindrayItem)
);


-- SIntegralH.dbo.LAB_MindrayResultado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_MindrayResultado;

CREATE TABLE SIntegralH.dbo.LAB_MindrayResultado (
	idMindrayResultado int IDENTITY(1,1) NOT NULL,
	protocolo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	fechaProtocolo datetime NOT NULL,
	idItemMindray int NOT NULL,
	descripcion varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	unidadMedida varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	valorObtenido varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	tipoValor varchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaResultado datetime NOT NULL,
	fechaRegistro datetime NOT NULL,
	estado int DEFAULT 0 NOT NULL,
	tipoMuestra varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_LAB_ResultadoHL7 PRIMARY KEY (idMindrayResultado)
);


-- SIntegralH.dbo.LAB_MiuraItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_MiuraItem;

CREATE TABLE SIntegralH.dbo.LAB_MiuraItem (
	idMiuraItem int IDENTITY(1,1) NOT NULL,
	idMiura varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idItem int NOT NULL,
	prefijo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	habilitado bit DEFAULT 1 NOT NULL,
	dilucion varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_MiuraItem PRIMARY KEY (idMiuraItem)
);


-- SIntegralH.dbo.LAB_MotivoRepeticionScreening definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_MotivoRepeticionScreening;

CREATE TABLE SIntegralH.dbo.LAB_MotivoRepeticionScreening (
	idMotivoRepeticionScreening int IDENTITY(1,1) NOT NULL,
	descripcion nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL
);


-- SIntegralH.dbo.LAB_Muestra definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Muestra;

CREATE TABLE SIntegralH.dbo.LAB_Muestra (
	idMuestra int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	codigo nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	nombre nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_Muestra PRIMARY KEY (idMuestra)
);


-- SIntegralH.dbo.LAB_Nomenclador definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Nomenclador;

CREATE TABLE SIntegralH.dbo.LAB_Nomenclador (
	Codigo nvarchar(255) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Descrip nvarchar(255) COLLATE Modern_Spanish_CI_AS NOT NULL,
	UG float NOT NULL,
	ValMod float NULL,
	Usuario nvarchar(255) COLLATE Modern_Spanish_CI_AS NOT NULL,
	FechaMod datetime NOT NULL,
	TipoPrest int NULL,
	ConsAmb bit NOT NULL,
	FactorProduccion int DEFAULT -1 NOT NULL,
	CONSTRAINT PK_LAB_Nomenclador PRIMARY KEY (Codigo)
);


-- SIntegralH.dbo.LAB_ObservacionResultado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ObservacionResultado;

CREATE TABLE SIntegralH.dbo.LAB_ObservacionResultado (
	idObservacionResultado int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idTipoServicio int DEFAULT 1 NOT NULL,
	codigo nvarchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_ObservacionResultado PRIMARY KEY (idObservacionResultado)
);


-- SIntegralH.dbo.LAB_Origen definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Origen;

CREATE TABLE SIntegralH.dbo.LAB_Origen (
	idOrigen int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	CONSTRAINT PK_LAB_Origen PRIMARY KEY (idOrigen)
);


-- SIntegralH.dbo.LAB_PerfilAntibiotico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_PerfilAntibiotico;

CREATE TABLE SIntegralH.dbo.LAB_PerfilAntibiotico (
	idPerfilAntibiotico int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT '01/01/1900' NOT NULL,
	CONSTRAINT PK_LAB_PerfilAntibiotico PRIMARY KEY (idPerfilAntibiotico)
);


-- SIntegralH.dbo.LAB_Peticion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Peticion;

CREATE TABLE SIntegralH.dbo.LAB_Peticion (
	idPeticion int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	fecha datetime NOT NULL,
	hora nchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT '00:00' NOT NULL,
	idPaciente int NOT NULL,
	idTipoServicio int NOT NULL,
	baja bit NOT NULL,
	idProtocolo int DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	observaciones nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	enviada bit DEFAULT 0 NOT NULL,
	idOrigen int DEFAULT 1 NOT NULL,
	idSector int DEFAULT 0 NOT NULL,
	sala varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	cama varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	solicitante varchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idMuestra int DEFAULT 0 NOT NULL,
	idSolicitante int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_Peticion PRIMARY KEY (idPeticion)
);


-- SIntegralH.dbo.LAB_PeticionItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_PeticionItem;

CREATE TABLE SIntegralH.dbo.LAB_PeticionItem (
	idPeticionItem int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPeticion int NOT NULL,
	idItem int NOT NULL,
	recomendacion nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_LAB_PeticionItem PRIMARY KEY (idPeticionItem)
);


-- SIntegralH.dbo.LAB_PracticaDeterminacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_PracticaDeterminacion;

CREATE TABLE SIntegralH.dbo.LAB_PracticaDeterminacion (
	idPracticaDeterminacion int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idItemPractica int NOT NULL,
	idItemDeterminacion int NOT NULL,
	titulo nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	orden int NOT NULL,
	formatoImpresion nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_PracticaDeterminacion PRIMARY KEY (idPracticaDeterminacion)
);


-- SIntegralH.dbo.LAB_Prioridad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Prioridad;

CREATE TABLE SIntegralH.dbo.LAB_Prioridad (
	idPrioridad int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	CONSTRAINT PK_LAB_Prioridad PRIMARY KEY (idPrioridad)
);


-- SIntegralH.dbo.LAB_ProtocoloDiagnostico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ProtocoloDiagnostico;

CREATE TABLE SIntegralH.dbo.LAB_ProtocoloDiagnostico (
	idProtocoloDiagnostico int IDENTITY(1,1) NOT NULL,
	idProtocolo int NOT NULL,
	idEfector int NOT NULL,
	idDiagnostico int NOT NULL,
	CONSTRAINT PK_LAB_ProtocoloDiagnostico PRIMARY KEY (idProtocoloDiagnostico)
);


-- SIntegralH.dbo.LAB_ProtocoloGermen definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ProtocoloGermen;

CREATE TABLE SIntegralH.dbo.LAB_ProtocoloGermen (
	idProtocoloGermen int IDENTITY(1,1) NOT NULL,
	idProtocolo int NOT NULL,
	idItem int DEFAULT 0 NOT NULL,
	idGermen int NOT NULL,
	atb bit DEFAULT 0 NOT NULL,
	observaciones nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int DEFAULT 0 NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	numeroAislamiento int DEFAULT '1' NOT NULL,
	idUsuarioValida int DEFAULT '0' NOT NULL,
	fechaValida datetime DEFAULT '01/01/1900' NOT NULL,
	CONSTRAINT PK_LAB_ProtocoloGermen PRIMARY KEY (idProtocoloGermen)
);


-- SIntegralH.dbo.LAB_ProtocoloIncidenciaCalidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ProtocoloIncidenciaCalidad;

CREATE TABLE SIntegralH.dbo.LAB_ProtocoloIncidenciaCalidad (
	idProtocoloIncidenciaCalidad int IDENTITY(1,1) NOT NULL,
	idProtocolo int NOT NULL,
	idEfector int NOT NULL,
	idIncidenciaCalidad int NOT NULL,
	CONSTRAINT PK_LAB_ProtocoloIncidenciaCalidad PRIMARY KEY (idProtocoloIncidenciaCalidad)
);


-- SIntegralH.dbo.LAB_ProtocoloWhonet definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ProtocoloWhonet;

CREATE TABLE SIntegralH.dbo.LAB_ProtocoloWhonet (
	idProtocoloWhonet int IDENTITY(1,1) NOT NULL,
	idProtocolo int NOT NULL,
	CONSTRAINT PK_LAB_ProtocoloWhonet PRIMARY KEY (idProtocoloWhonet)
);


-- SIntegralH.dbo.LAB_Recomendacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Recomendacion;

CREATE TABLE SIntegralH.dbo.LAB_Recomendacion (
	idRecomendacion int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_Recomendacion PRIMARY KEY (idRecomendacion)
);


-- SIntegralH.dbo.LAB_RelSivilaSil definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_RelSivilaSil;

CREATE TABLE SIntegralH.dbo.LAB_RelSivilaSil (
	idRelSivilaSil int IDENTITY(1,1) NOT NULL,
	idSivilaGrupo int NOT NULL,
	idSivilaEtiologia int NOT NULL,
	semana varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigoSil varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	cantidadRegistros int NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_RelSivilaSil PRIMARY KEY (idRelSivilaSil)
);


-- SIntegralH.dbo.LAB_ResultadoItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ResultadoItem;

CREATE TABLE SIntegralH.dbo.LAB_ResultadoItem (
	idResultadoItem int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idItem int NOT NULL,
	resultado nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_ResultadoItem PRIMARY KEY (idResultadoItem)
);


-- SIntegralH.dbo.LAB_Rutina definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Rutina;

CREATE TABLE SIntegralH.dbo.LAB_Rutina (
	idRutina int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idTipoServicio int NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	peticionElectronica bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_Rutina PRIMARY KEY (idRutina)
);


-- SIntegralH.dbo.LAB_SectorServicio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SectorServicio;

CREATE TABLE SIntegralH.dbo.LAB_SectorServicio (
	idSectorServicio int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	prefijo varchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_SectorNumeracion PRIMARY KEY (idSectorServicio)
);


-- SIntegralH.dbo.LAB_SolicitanteExterno definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SolicitanteExterno;

CREATE TABLE SIntegralH.dbo.LAB_SolicitanteExterno (
	idSolicitanteExterno int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	apellido nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	matricula nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_ProfesionalExterno PRIMARY KEY (idSolicitanteExterno)
);


-- SIntegralH.dbo.LAB_SolicitudScreening definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SolicitudScreening;

CREATE TABLE SIntegralH.dbo.LAB_SolicitudScreening (
	idSolicitudScreening int IDENTITY(1,1) NOT NULL,
	idSolicitudScreeningOrigen int NOT NULL,
	idProtocolo int NOT NULL,
	numeroTarjeta int NOT NULL,
	medicoSolicitante nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	apellidoMaterno nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	apellidoPaterno nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	numerodocumentoParentesco int NOT NULL,
	nombreParentesco nvarchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	fechaNacimientoParentesco datetime NULL,
	idLugarControl int NOT NULL,
	horaNacimiento nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	edadGestacional int NOT NULL,
	peso decimal(18,4) NOT NULL,
	primeraMuestra bit NOT NULL,
	motivoRepeticion varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	fechaExtraccion datetime NOT NULL,
	horaExtraccion nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	ingestaLeche24Horas bit NOT NULL,
	tipoAlimentacion varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	antibiotico bit NOT NULL,
	transfusion bit NOT NULL,
	corticoides bit NOT NULL,
	dopamina bit NOT NULL,
	enfermedadTiroideaMaterna bit NOT NULL,
	antecedentesMaternos nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	corticoidesMaterno bit NOT NULL,
	fechaCargaOrigen datetime NOT NULL,
	fechaEnvioOrigen datetime NOT NULL
);


-- SIntegralH.dbo.LAB_SolicitudScreeningAlarma definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SolicitudScreeningAlarma;

CREATE TABLE SIntegralH.dbo.LAB_SolicitudScreeningAlarma (
	idAlarmaScreening int IDENTITY(1,1) NOT NULL,
	idSolicitudScreening int NOT NULL,
	descripcion nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL
);


-- SIntegralH.dbo.LAB_SyncConfig definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SyncConfig;

CREATE TABLE SIntegralH.dbo.LAB_SyncConfig (
	servidorUpstream varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	idEfector int NOT NULL,
	dbUpstream varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	diasASincronizar int NOT NULL
);


-- SIntegralH.dbo.LAB_SyncStatus definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SyncStatus;

CREATE TABLE SIntegralH.dbo.LAB_SyncStatus (
	id int IDENTITY(1,1) NOT NULL,
	fechaInicio datetime NOT NULL,
	fechaFin datetime NULL,
	cantidadRegistrosEncabezado int NULL,
	fechaFinUpload datetime NULL,
	cantidadRegistrosDetalle int NULL,
	CONSTRAINT LAB_SyncStatus_PK PRIMARY KEY (id)
);


-- SIntegralH.dbo.LAB_SysmexItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SysmexItem;

CREATE TABLE SIntegralH.dbo.LAB_SysmexItem (
	idSysmexItem int IDENTITY(1,1) NOT NULL,
	idSysmex varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idItem int NOT NULL,
	habilitado bit DEFAULT 1 NOT NULL,
	redondeo bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_LAB_SysmexItem PRIMARY KEY (idSysmexItem)
);


-- SIntegralH.dbo.LAB_SysmexResultado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_SysmexResultado;

CREATE TABLE SIntegralH.dbo.LAB_SysmexResultado (
	idSysmexResultado int IDENTITY(1,1) NOT NULL,
	protocolo varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idItemSysmex varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	unidadMedida varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	valorObtenido varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_LAB_SysmexResultado PRIMARY KEY (idSysmexResultado)
);


-- SIntegralH.dbo.LAB_TempProtocoloEnvio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_TempProtocoloEnvio;

CREATE TABLE SIntegralH.dbo.LAB_TempProtocoloEnvio (
	idTempProtocoloEnvio int IDENTITY(1,1) NOT NULL,
	numeroProtocolo varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	tipoMuestra varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	iditem varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	paciente varchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	anioNacimiento varchar(8) COLLATE Modern_Spanish_CI_AS NOT NULL,
	sexo varchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	sectorSolicitante varchar(150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	medicoSolicitante varchar(150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	urgente varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idMuestra int DEFAULT 0 NOT NULL,
	equipo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_LAB_TempProtocoloEnvio PRIMARY KEY (idTempProtocoloEnvio)
);


-- SIntegralH.dbo.LAB_TempSolicitudScreening definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_TempSolicitudScreening;

CREATE TABLE SIntegralH.dbo.LAB_TempSolicitudScreening (
	idTempSolicitudScreening int IDENTITY(1,1) NOT NULL,
	idSolicitudScreening int NOT NULL,
	idPaciente int NOT NULL,
	idEfectorSolicitante int NOT NULL,
	numeroTarjeta int NOT NULL,
	medicoSolicitante nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	apellidoMaterno nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	apellidoPaterno nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	numerodocumentoParentesco int NOT NULL,
	nombreParentesco nvarchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	fechaNacimientoParentesco datetime NULL,
	horaNacimiento nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	edadGestacional int NOT NULL,
	peso decimal(18,4) NOT NULL,
	primeraMuestra bit NOT NULL,
	idMotivoRepeticion int NULL,
	fechaExtraccion datetime NOT NULL,
	horaExtraccion nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	ingestaLeche24Horas bit NOT NULL,
	tipoAlimentacion nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	antibiotico bit NOT NULL,
	transfusion bit NOT NULL,
	corticoides bit NOT NULL,
	dopamina bit NOT NULL,
	enfermedadTiroideaMaterna bit NOT NULL,
	antecedentesMaternos nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	corticoidesMaterno bit NOT NULL,
	fechaRegistro datetime NOT NULL,
	fechaEnvio datetime NOT NULL,
	idLugarControl int NOT NULL,
	numeroDocumento int NOT NULL,
	apellido varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaNacimiento datetime NOT NULL,
	idSexo int NOT NULL,
	informacionContacto varchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	analisis varchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_LAB_SolicitudScreening PRIMARY KEY (idTempSolicitudScreening)
);


-- SIntegralH.dbo.LAB_Temp_ResultadoDetalle definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Temp_ResultadoDetalle;

CREATE TABLE SIntegralH.dbo.LAB_Temp_ResultadoDetalle (
	idProtocolo int NOT NULL,
	idEfector int NOT NULL,
	idDetalleProtocolo int NOT NULL,
	codigoNomenclador varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NULL,
	codigo nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	ordenArea int NOT NULL,
	orden int NOT NULL,
	area nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	grupo nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	item nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	observaciones nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	esTitulo varchar(2) COLLATE Modern_Spanish_CI_AS NOT NULL,
	derivado nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	unidad nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	hiv bit NULL,
	metodo nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	valorReferencia nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	orden1 int NOT NULL,
	muestra nvarchar(2) COLLATE Modern_Spanish_CI_AS NOT NULL,
	conresultado int NOT NULL,
	resultado nvarchar(4000) COLLATE Modern_Spanish_CI_AS NULL,
	codigo2 nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	profesional_val nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_LAB_Temp_ResultadoDetalle_1 PRIMARY KEY (idProtocolo,idEfector,idDetalleProtocolo)
);


-- SIntegralH.dbo.LAB_Temp_ResultadoEncabezado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Temp_ResultadoEncabezado;

CREATE TABLE SIntegralH.dbo.LAB_Temp_ResultadoEncabezado (
	idProtocolo int NOT NULL,
	idEfector int NOT NULL,
	apellido nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	edad int NOT NULL,
	unidadEdad varchar(5) COLLATE Modern_Spanish_CI_AS NULL,
	fechaNacimiento varchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	sexo nvarchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	numeroDocumento int NOT NULL,
	fecha varchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	fecha1 datetime NOT NULL,
	domicilio nvarchar(261) COLLATE Modern_Spanish_CI_AS NULL,
	HC int NOT NULL,
	prioridad nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	origen nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	numero varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	hiv bit NULL,
	solicitante nvarchar(205) COLLATE Modern_Spanish_CI_AS NULL,
	sector varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	sala varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	cama varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	embarazo varchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	EfectorSolicitante nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idSolicitudScreening int NULL,
	fechaRecibeScreening datetime NULL,
	observacionesResultados nvarchar(4000) COLLATE Modern_Spanish_CI_AS NULL,
	tipoMuestra nvarchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	baja bit DEFAULT 0 NOT NULL,
	idLocalidad int NULL,
	idProvincia int NULL,
	telefonoFijo nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	telefonoCelular nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_LAB_Temp_ResultadoEncabezado PRIMARY KEY (idProtocolo,idEfector)
);


-- SIntegralH.dbo.LAB_TipoIncidenciaCalidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_TipoIncidenciaCalidad;

CREATE TABLE SIntegralH.dbo.LAB_TipoIncidenciaCalidad (
	idTipoIncidenciaCalidad int IDENTITY(1,1) NOT NULL,
	nombre varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_LAB_TipoIncidenciaCalidad PRIMARY KEY (idTipoIncidenciaCalidad)
);


-- SIntegralH.dbo.LAB_TipoServicio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_TipoServicio;

CREATE TABLE SIntegralH.dbo.LAB_TipoServicio (
	idTipoServicio int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	CONSTRAINT PK_LAB_TipoServicio PRIMARY KEY (idTipoServicio)
);


-- SIntegralH.dbo.LAB_Turno definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Turno;

CREATE TABLE SIntegralH.dbo.LAB_Turno (
	idTurno int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	fecha datetime NOT NULL,
	hora nchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT '00:00' NOT NULL,
	idPaciente int NOT NULL,
	idTipoServicio int NOT NULL,
	idObraSocial int NOT NULL,
	baja bit NOT NULL,
	idProtocolo int DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	idSector int DEFAULT '0' NOT NULL,
	idEspecialistaSolicitante int DEFAULT '0' NOT NULL,
	idItem int DEFAULT '0' NOT NULL,
	CONSTRAINT PK_LAB_Turno PRIMARY KEY (idTurno)
);


-- SIntegralH.dbo.LAB_TurnoDiagnostico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_TurnoDiagnostico;

CREATE TABLE SIntegralH.dbo.LAB_TurnoDiagnostico (
	idTurnoDiagnostico int IDENTITY(1,1) NOT NULL,
	idTurno int NOT NULL,
	idEfector int NOT NULL,
	idDiagnostico int NOT NULL,
	CONSTRAINT PK_LAB_TurnoDiagnostico PRIMARY KEY (idTurnoDiagnostico)
);


-- SIntegralH.dbo.LAB_TurnoItem definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_TurnoItem;

CREATE TABLE SIntegralH.dbo.LAB_TurnoItem (
	idTurnoItem int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idTurno int NOT NULL,
	idItem int NOT NULL,
	recomendacion nvarchar(4000) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_LAB_TurnoItem PRIMARY KEY (idTurnoItem)
);


-- SIntegralH.dbo.LAB_UnidadMedida definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_UnidadMedida;

CREATE TABLE SIntegralH.dbo.LAB_UnidadMedida (
	idUnidadMedida int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_UnidadMedida PRIMARY KEY (idUnidadMedida)
);


-- SIntegralH.dbo.LAB_ValorReferencia definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_ValorReferencia;

CREATE TABLE SIntegralH.dbo.LAB_ValorReferencia (
	idValorReferencia int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idItem int NOT NULL,
	sexo nvarchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	todasEdades bit NOT NULL,
	edadDesde int NOT NULL,
	edadHasta int NOT NULL,
	unidadEdad int DEFAULT 0 NOT NULL,
	idMetodo int NOT NULL,
	tipoValor int DEFAULT 0 NOT NULL,
	valorMinimo decimal(18,4) NOT NULL,
	valorMaximo decimal(18,4) NOT NULL,
	observacion nvarchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_LAB_ValorReferencia PRIMARY KEY (idValorReferencia)
);


-- SIntegralH.dbo.Lab_Feriado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Lab_Feriado;

CREATE TABLE SIntegralH.dbo.Lab_Feriado (
	idFeriado int IDENTITY(1,1) NOT NULL,
	fecha datetime DEFAULT '19000101' NOT NULL,
	CONSTRAINT PK_Lab_Feriado PRIMARY KEY (idFeriado)
);


-- SIntegralH.dbo.ODO_Nomenclador definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.ODO_Nomenclador;

CREATE TABLE SIntegralH.dbo.ODO_Nomenclador (
	idNomenclador int NOT NULL,
	codigo char(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	descripcion varchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	clasificacion varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	piezaDental bit NOT NULL,
	CONSTRAINT PK_ODO_Nomenclador PRIMARY KEY (idNomenclador)
);


-- SIntegralH.dbo.ODO_Programa definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.ODO_Programa;

CREATE TABLE SIntegralH.dbo.ODO_Programa (
	idProgramaOdontologia int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_ODO_Programa PRIMARY KEY (idProgramaOdontologia)
);


-- SIntegralH.dbo.SGH_Pacientes definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.SGH_Pacientes;

CREATE TABLE SIntegralH.dbo.SGH_Pacientes (
	Efector int NOT NULL,
	Paciente int NOT NULL,
	HC int NULL,
	Apellido nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	Nombres nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Sexo nvarchar(1) COLLATE Modern_Spanish_CI_AS NULL,
	fNacimiento datetime NULL,
	DNI int NULL,
	TipoDoc nvarchar(3) COLLATE Modern_Spanish_CI_AS NULL,
	LocPac int NULL,
	Domicilio nvarchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	Telefono nvarchar(30) COLLATE Modern_Spanish_CI_AS NULL,
	Referencia varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	Barrio int NULL,
	OSocial int NULL,
	NroAfiliado nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	Carga nvarchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	MadreDNI int NULL,
	MadreHC int NULL,
	Madre varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	HCUbic int NULL,
	PacienteAR bit NULL,
	Cronico bit NULL,
	Nacionalidad int NULL,
	FichaAR int NULL,
	EdadCorregAR datetime NULL,
	Localidad int NULL,
	Usuario nvarchar(20) COLLATE Modern_Spanish_CI_AS NOT NULL,
	FechaMod datetime NOT NULL,
	Factor int NULL,
	Grupo int NULL,
	BcoSangre bit NULL,
	Estado bit NULL,
	PlanSalud bit NULL,
	SeguroPublico bit NULL,
	DocTipo int NULL,
	Servicio int NULL,
	NroDoc int NULL,
	Cuit nvarchar(13) COLLATE Modern_Spanish_CI_AS NULL,
	HistClinica int NULL,
	Inactivo bit NULL,
	Actualizado bit NULL
);


-- SIntegralH.dbo.Sys_Antecedente definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Antecedente;

CREATE TABLE SIntegralH.dbo.Sys_Antecedente (
	idAntecedente int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idTipoAntecedente int NULL,
	grupo int DEFAULT '0' NOT NULL,
	activo bit DEFAULT '0' NOT NULL,
	CONSTRAINT PK_Sys_Antecedentes PRIMARY KEY (idAntecedente)
);


-- SIntegralH.dbo.Sys_Barrio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Barrio;

CREATE TABLE SIntegralH.dbo.Sys_Barrio (
	idBarrio int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idLocalidad int NOT NULL,
	codigoIndec varchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_SIH_Barrio PRIMARY KEY (idBarrio)
);


-- SIntegralH.dbo.Sys_CIE10 definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_CIE10;

CREATE TABLE SIntegralH.dbo.Sys_CIE10 (
	ID int IDENTITY(1,1) NOT NULL,
	CAPITULO nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	GRUPOCIE10 nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CAUSA nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	SUBCAUSA nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CODIGO nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Nombre nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Sinonimo varchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	DescripCap nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Modif float NULL,
	CEPSAP nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	C2 bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_Sys_CIE10 PRIMARY KEY (ID)
);


-- SIntegralH.dbo.Sys_CIE10Capitulo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_CIE10Capitulo;

CREATE TABLE SIntegralH.dbo.Sys_CIE10Capitulo (
	idCie10Capitulo int IDENTITY(1,1) NOT NULL,
	CAPITULO nvarchar(2) COLLATE Modern_Spanish_CI_AS NOT NULL,
	DESCRIP nvarchar(135) COLLATE Modern_Spanish_CI_AS NOT NULL,
	RANGO nvarchar(7) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CAPIROM nvarchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_CIE10Capitulo PRIMARY KEY (idCie10Capitulo)
);


-- SIntegralH.dbo.Sys_CIE10_del_sips definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_CIE10_del_sips;

CREATE TABLE SIntegralH.dbo.Sys_CIE10_del_sips (
	ID int NOT NULL,
	CAPITULO nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	GRUPOCIE10 nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CAUSA nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	SUBCAUSA nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CODIGO nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Nombre nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Sinonimo nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	DescripCap nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Modif float NULL,
	CEPSAP nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	C2 bit NOT NULL
);


-- SIntegralH.dbo.Sys_CIE10_old definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_CIE10_old;

CREATE TABLE SIntegralH.dbo.Sys_CIE10_old (
	ID int IDENTITY(1,1) NOT NULL,
	CAPITULO nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	GRUPOCIE10 nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CAUSA nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	SUBCAUSA nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CODIGO nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Nombre nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	DescripCap nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	Modif float NULL,
	Sinonimo varchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	CEPSAP nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	C2 bit DEFAULT '0' NOT NULL,
	CONSTRAINT PK_Sys_CIE100 PRIMARY KEY (ID)
);


-- SIntegralH.dbo.Sys_CalendarioEpidemiologico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_CalendarioEpidemiologico;

CREATE TABLE SIntegralH.dbo.Sys_CalendarioEpidemiologico (
	idCalendarioEpidemiologico int IDENTITY(1,1) NOT NULL,
	semana int NOT NULL,
	anio int NOT NULL,
	fechaDesde datetime DEFAULT '01/01/1900' NOT NULL,
	fechaHasta datetime DEFAULT '01/01/1900' NOT NULL,
	CONSTRAINT PK_Sys_CalendarioEpidemiologico PRIMARY KEY (idCalendarioEpidemiologico)
);


-- SIntegralH.dbo.Sys_CepSap definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_CepSap;

CREATE TABLE SIntegralH.dbo.Sys_CepSap (
	Codigo varchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Indice varchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Nombre varchar(200) COLLATE Modern_Spanish_CI_AS NULL,
	C2 varchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	Cronico bit NULL,
	TipoDiag int NULL,
	Capitulo int NULL
);


-- SIntegralH.dbo.Sys_Departamento definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Departamento;

CREATE TABLE SIntegralH.dbo.Sys_Departamento (
	idDepartamento int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idProvincia int NOT NULL,
	codigoINDEC nvarchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Sys_Departamento PRIMARY KEY (idDepartamento)
);


-- SIntegralH.dbo.Sys_Direcciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Direcciones;

CREATE TABLE SIntegralH.dbo.Sys_Direcciones (
	idDireccion numeric(18,0) IDENTITY(1,1) NOT NULL,
	Nombre nchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	Responsable nchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	Telefono nchar(30) COLLATE Modern_Spanish_CI_AS NULL,
	email nchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Sys_Direccion PRIMARY KEY (idDireccion)
);


-- SIntegralH.dbo.Sys_Efector definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Efector;

CREATE TABLE SIntegralH.dbo.Sys_Efector (
	idEfector int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idZona int NOT NULL,
	nombreNacion nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	complejidad nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idEfectorSuperior int NOT NULL,
	domicilio nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	telefono nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	reponsable nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigoRemediar nvarchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	cuie varchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	idTipoEfector int NULL,
	codigoSisa varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_SIH_Efector PRIMARY KEY (idEfector)
);


-- SIntegralH.dbo.Sys_Especialidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Especialidad;

CREATE TABLE SIntegralH.dbo.Sys_Especialidad (
	idEspecialidad int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigo int NOT NULL,
	backColor nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	foreColor nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigoNacion int NOT NULL,
	unidadOperativa varchar(5) COLLATE Modern_Spanish_CI_AS NULL,
	conceptId_snomed varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Sys_Especialidad PRIMARY KEY (idEspecialidad)
);


-- SIntegralH.dbo.Sys_Estado definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Estado;

CREATE TABLE SIntegralH.dbo.Sys_Estado (
	idEstado int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_Estado PRIMARY KEY (idEstado)
);


-- SIntegralH.dbo.Sys_EstadoCivil definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_EstadoCivil;

CREATE TABLE SIntegralH.dbo.Sys_EstadoCivil (
	idEstadoCivil int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_EstadoCivil PRIMARY KEY (idEstadoCivil)
);


-- SIntegralH.dbo.Sys_Idioma definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Idioma;

CREATE TABLE SIntegralH.dbo.Sys_Idioma (
	idIdioma int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_Idioma PRIMARY KEY (idIdioma)
);


-- SIntegralH.dbo.Sys_Localidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Localidad;

CREATE TABLE SIntegralH.dbo.Sys_Localidad (
	idLocalidad int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigoPostal char(12) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idDepartamento int NOT NULL,
	codigoINDEC nvarchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Sys_Localidad PRIMARY KEY (idLocalidad)
);


-- SIntegralH.dbo.Sys_MedicamentoRubro definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_MedicamentoRubro;

CREATE TABLE SIntegralH.dbo.Sys_MedicamentoRubro (
	idMedicamentoRubro int NOT NULL,
	padre int NULL,
	nombre nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	rubroPrimerNivel int NULL,
	CONSTRAINT PK_Sys_MedicamentoRubro_1 PRIMARY KEY (idMedicamentoRubro)
);


-- SIntegralH.dbo.Sys_Modulo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Modulo;

CREATE TABLE SIntegralH.dbo.Sys_Modulo (
	idModulo int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	url varchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	icono varchar(500) COLLATE Modern_Spanish_CI_AS NULL,
	descripcion varchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	orden int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_Sys_Modulo PRIMARY KEY (idModulo)
);


-- SIntegralH.dbo.Sys_MotivoNI definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_MotivoNI;

CREATE TABLE SIntegralH.dbo.Sys_MotivoNI (
	idMotivoNI int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_MotivoNI PRIMARY KEY (idMotivoNI)
);


-- SIntegralH.dbo.Sys_MovimientoHistoriaClinica definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_MovimientoHistoriaClinica;

CREATE TABLE SIntegralH.dbo.Sys_MovimientoHistoriaClinica (
	idMovimientoHistoriaClinica int IDENTITY(1,1) NOT NULL,
	idTurno int NOT NULL,
	fechaMovimiento datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	usuario varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_MovimientoHistoriaClinica PRIMARY KEY (idMovimientoHistoriaClinica)
);


-- SIntegralH.dbo.Sys_Municipio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Municipio;

CREATE TABLE SIntegralH.dbo.Sys_Municipio (
	idMunicipio int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_Municipio PRIMARY KEY (idMunicipio)
);


-- SIntegralH.dbo.Sys_NivelInstruccion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_NivelInstruccion;

CREATE TABLE SIntegralH.dbo.Sys_NivelInstruccion (
	idNivelInstruccion int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_SIH_NivelInstruccion PRIMARY KEY (idNivelInstruccion)
);


-- SIntegralH.dbo.Sys_ObraSocial definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_ObraSocial;

CREATE TABLE SIntegralH.dbo.Sys_ObraSocial (
	idObraSocial int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	sigla nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigoNacion varchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	cuenta varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	domicilio varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoIva int NOT NULL,
	cuit varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	contacto varchar(500) COLLATE Modern_Spanish_CI_AS NOT NULL,
	telefono varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoObraSocial int NOT NULL,
	idObraSocialDepende int NOT NULL,
	facturaPerCapita bit NOT NULL,
	facturaCarteraFija bit NOT NULL,
	facturaAjuste bit NOT NULL,
	facturaPorcentajeAjuste decimal(18,2) NOT NULL,
	nroOrden int NOT NULL,
	permiteFacturaFueraConvenio bit NOT NULL,
	CONSTRAINT PK_SIH_ObraSocial PRIMARY KEY (idObraSocial)
);


-- SIntegralH.dbo.Sys_Ocupacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Ocupacion;

CREATE TABLE SIntegralH.dbo.Sys_Ocupacion (
	idOcupacion int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigo varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	activo bit DEFAULT '1' NOT NULL,
	CONSTRAINT PK_Sys_Ocupacion PRIMARY KEY (idOcupacion)
);
 CREATE NONCLUSTERED INDEX PK_Ocupacion ON SIntegralH.dbo.Sys_Ocupacion (  nombre ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX PK_idOcupacion ON SIntegralH.dbo.Sys_Ocupacion (  idOcupacion ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.Sys_Organismo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Organismo;

CREATE TABLE SIntegralH.dbo.Sys_Organismo (
	idOrganismo int IDENTITY(1,1) NOT NULL,
	nombre varchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_Organismo PRIMARY KEY (idOrganismo)
);


-- SIntegralH.dbo.Sys_PacienteCeliaco definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_PacienteCeliaco;

CREATE TABLE SIntegralH.dbo.Sys_PacienteCeliaco (
	idPacienteCeliaco int IDENTITY(1,1) NOT NULL,
	idPaciente int NOT NULL,
	activo nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaAlta datetime NOT NULL,
	CONSTRAINT PK_Sys_PacienteCeliaco PRIMARY KEY (idPacienteCeliaco)
);


-- SIntegralH.dbo.Sys_Pais definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Pais;

CREATE TABLE SIntegralH.dbo.Sys_Pais (
	idPais int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	codigoINDEC nvarchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_SIH_Pais PRIMARY KEY (idPais)
);


-- SIntegralH.dbo.Sys_ParentescoTipo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_ParentescoTipo;

CREATE TABLE SIntegralH.dbo.Sys_ParentescoTipo (
	id int IDENTITY(1,1) NOT NULL,
	Nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Sys_ParentescoTipo PRIMARY KEY (id)
);


-- SIntegralH.dbo.Sys_Perfil definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Perfil;

CREATE TABLE SIntegralH.dbo.Sys_Perfil (
	idPerfil int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	activo bit DEFAULT 1 NOT NULL,
	idUsuario int DEFAULT 0 NOT NULL,
	fechaActualizacion datetime DEFAULT '01/01/1900' NOT NULL,
	CONSTRAINT PK_Sys_Perfil PRIMARY KEY (idPerfil)
);


-- SIntegralH.dbo.Sys_Poblacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Poblacion;

CREATE TABLE SIntegralH.dbo.Sys_Poblacion (
	idPoblacion int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_Poblacion PRIMARY KEY (idPoblacion)
);


-- SIntegralH.dbo.Sys_Profesion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Profesion;

CREATE TABLE SIntegralH.dbo.Sys_Profesion (
	idProfesion int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_SIH_Profesion PRIMARY KEY (idProfesion)
);


-- SIntegralH.dbo.Sys_RelEspecialidadEfector definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelEspecialidadEfector;

CREATE TABLE SIntegralH.dbo.Sys_RelEspecialidadEfector (
	idRelEspecialidadEfector int IDENTITY(1,1) NOT NULL,
	idEspecialidad int NOT NULL,
	idEfector int NOT NULL,
	duracionTurno int NOT NULL,
	porcentajeTurnosDia int DEFAULT 0 NOT NULL,
	porcentajeTurnosAnticipado int DEFAULT 0 NOT NULL,
	maximoSobreturnos int DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_Sys_RelEspecialidadEfector PRIMARY KEY (idRelEspecialidadEfector)
);


-- SIntegralH.dbo.Sys_RelFormularioCobertura definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelFormularioCobertura;

CREATE TABLE SIntegralH.dbo.Sys_RelFormularioCobertura (
	idRelFormularioCobertura int IDENTITY(1,1) NOT NULL,
	idFormulario int DEFAULT 0 NOT NULL,
	idTipoCobertura int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_Sys_RelFormularioCobertura PRIMARY KEY (idRelFormularioCobertura)
);


-- SIntegralH.dbo.Sys_Servicio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Servicio;

CREATE TABLE SIntegralH.dbo.Sys_Servicio (
	idServicio int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	unidadOperativa nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	activo bit NOT NULL,
	CONSTRAINT PK_Sys_Servicio PRIMARY KEY (idServicio)
);


-- SIntegralH.dbo.Sys_Sexo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Sexo;

CREATE TABLE SIntegralH.dbo.Sys_Sexo (
	idSexo int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_Sexo PRIMARY KEY (idSexo)
);


-- SIntegralH.dbo.Sys_SituacionLaboral definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_SituacionLaboral;

CREATE TABLE SIntegralH.dbo.Sys_SituacionLaboral (
	idSituacionLaboral int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_SIH_SituacionLaboral PRIMARY KEY (idSituacionLaboral)
);


-- SIntegralH.dbo.Sys_TipoAntecedente definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoAntecedente;

CREATE TABLE SIntegralH.dbo.Sys_TipoAntecedente (
	idTipoAntecedente int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_TipoAntecedente PRIMARY KEY (idTipoAntecedente)
);


-- SIntegralH.dbo.Sys_TipoCobertura definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoCobertura;

CREATE TABLE SIntegralH.dbo.Sys_TipoCobertura (
	idTipoCobertura int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL
);


-- SIntegralH.dbo.Sys_TipoDocumento definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoDocumento;

CREATE TABLE SIntegralH.dbo.Sys_TipoDocumento (
	idTipoDocumento int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_SIH_TipoDocumento PRIMARY KEY (idTipoDocumento)
);


-- SIntegralH.dbo.Sys_TipoEfector definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoEfector;

CREATE TABLE SIntegralH.dbo.Sys_TipoEfector (
	idTipoEfector int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_TipoEfector PRIMARY KEY (idTipoEfector)
);


-- SIntegralH.dbo.Sys_TipoEspecialidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoEspecialidad;

CREATE TABLE SIntegralH.dbo.Sys_TipoEspecialidad (
	idTipoEspecialidad int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_TipoEspecialidad PRIMARY KEY (idTipoEspecialidad)
);


-- SIntegralH.dbo.Sys_TipoObraSocial definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoObraSocial;

CREATE TABLE SIntegralH.dbo.Sys_TipoObraSocial (
	idTipoObraSocial int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_TipoObraSocial PRIMARY KEY (idTipoObraSocial)
);


-- SIntegralH.dbo.Sys_TipoProfesional definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_TipoProfesional;

CREATE TABLE SIntegralH.dbo.Sys_TipoProfesional (
	idTipoProfesional int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Sys_TipoProfesional PRIMARY KEY (idTipoProfesional)
);


-- SIntegralH.dbo.Sys_Zona definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Zona;

CREATE TABLE SIntegralH.dbo.Sys_Zona (
	idZona int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idLocalidad int NOT NULL,
	responsable nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Zona nvarchar(3) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_SIH_Zona PRIMARY KEY (idZona)
);


-- SIntegralH.dbo.Temp_Mensaje definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Temp_Mensaje;

CREATE TABLE SIntegralH.dbo.Temp_Mensaje (
	idMensaje int IDENTITY(1,1) NOT NULL,
	mensaje nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_Temp_Mensaje PRIMARY KEY (idMensaje)
);


-- SIntegralH.dbo.Ubicaciones_Subtipos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Ubicaciones_Subtipos;

CREATE TABLE SIntegralH.dbo.Ubicaciones_Subtipos (
	Codigo int NOT NULL,
	Nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Ubicaciones_Subtipos_1 PRIMARY KEY (Codigo)
);


-- SIntegralH.dbo.Ubicaciones_Tipos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Ubicaciones_Tipos;

CREATE TABLE SIntegralH.dbo.Ubicaciones_Tipos (
	Codigo int NOT NULL,
	Nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Ubicaciones_Tipos PRIMARY KEY (Codigo)
);


-- SIntegralH.dbo.VGI_AClinicosDet definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.VGI_AClinicosDet;

CREATE TABLE SIntegralH.dbo.VGI_AClinicosDet (
	idVGIDatos int NOT NULL,
	idVGIAClinico numeric(18,0) IDENTITY(1,1) NOT NULL,
	TA nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	Peso numeric(10,2) NULL,
	Talla numeric(10,2) NULL,
	IMC numeric(10,2) NULL,
	HTA nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	DBT nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Dislip nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	IRC nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	CardioIsq nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	ACV nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Amputacion nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Tabaquismo nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Alcoholismo nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Parkinson nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Demencia nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Prostatismo nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Incontinencia nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Neuplasias nchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	Otros nchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	RCVG nchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	VisionConducir nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	VacunacionDT nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	VacunacionHepB nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	VacunacionGripe nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	VacunacionNeumococo nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	AudicionPSeguirConv nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Medicacion1 int NULL,
	Medicacion2 int NULL,
	Medicacion3 int NULL,
	Medicacion4 int NULL,
	Medicacion5 int NULL,
	CaidasFrecuentes nchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	NeuplaciaDet nchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_VGI_AClinicosDet PRIMARY KEY (idVGIAClinico)
);


-- SIntegralH.dbo.VGI_CInterconsultaItems definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.VGI_CInterconsultaItems;

CREATE TABLE SIntegralH.dbo.VGI_CInterconsultaItems (
	idCInterconsultaItems int NOT NULL,
	idItems int NULL,
	Nombre nvarchar(200) COLLATE Modern_Spanish_CI_AS NULL,
	Valor int NULL,
	CInterconsulta varchar(100) COLLATE Modern_Spanish_CI_AS NULL
);


-- SIntegralH.dbo.muestras$ definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.muestras$;

CREATE TABLE SIntegralH.dbo.muestras$ (
	idEfector float NULL,
	codigo nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	nombre nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	baja float NULL,
	idUsuarioRegistro float NULL,
	fechaRegistro datetime NULL
);


-- SIntegralH.dbo.[sgh_027.Pacientes] definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.[sgh_027.Pacientes];

CREATE TABLE SIntegralH.dbo.[sgh_027.Pacientes] (
	Efector int NOT NULL,
	Paciente int NOT NULL,
	HC int NULL,
	Apellido nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	Nombres nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	Sexo nvarchar(1) COLLATE Modern_Spanish_CI_AS NULL,
	fNacimiento datetime NULL,
	DNI int NULL,
	TipoDoc nvarchar(3) COLLATE Modern_Spanish_CI_AS NULL,
	LocPac int NULL,
	Domicilio nvarchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	Telefono nvarchar(30) COLLATE Modern_Spanish_CI_AS NULL,
	Referencia varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	Barrio int NULL,
	OSocial int NULL,
	NroAfiliado nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	Carga nvarchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	MadreDNI int NULL,
	MadreHC int NULL,
	Madre varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	HCUbic int NULL,
	PacienteAR bit NULL,
	Cronico bit NULL,
	Nacionalidad int NULL,
	FichaAR int NULL,
	EdadCorregAR datetime NULL,
	Localidad int NULL,
	Usuario nvarchar(20) COLLATE Modern_Spanish_CI_AS NOT NULL,
	FechaMod datetime NOT NULL,
	Factor int NULL,
	Grupo int NULL,
	BcoSangre bit NULL,
	Estado bit NULL,
	PlanSalud bit NULL,
	SeguroPublico bit NULL,
	DocTipo int NULL,
	Servicio int NULL,
	NroDoc int NULL,
	Cuit nvarchar(13) COLLATE Modern_Spanish_CI_AS NULL,
	HistClinica int NULL,
	Inactivo bit NULL,
	Actualizado bit NULL
);


-- SIntegralH.dbo.sys_Establecimiento definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.sys_Establecimiento;

CREATE TABLE SIntegralH.dbo.sys_Establecimiento (
	idEstablecimiento int NOT NULL,
	Localidad varchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	Nombre varchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	idZona int NOT NULL,
	idLocalidad int NULL,
	idEfector int NULL,
	CONSTRAINT PK_sys_Establecimiento PRIMARY KEY (idEstablecimiento)
);


-- SIntegralH.dbo.sysdiagrams definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.sysdiagrams;

CREATE TABLE SIntegralH.dbo.sysdiagrams (
	name sysname COLLATE Modern_Spanish_CI_AS NOT NULL,
	principal_id int NOT NULL,
	diagram_id int IDENTITY(1,1) NOT NULL,
	version int NULL,
	definition varbinary(MAX) NULL,
	CONSTRAINT PK__sysdiagrams__145C0A3F PRIMARY KEY (diagram_id),
	CONSTRAINT UK_principal_name UNIQUE (principal_id,name)
);


-- SIntegralH.dbo.vgi_Criterios definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.vgi_Criterios;

CREATE TABLE SIntegralH.dbo.vgi_Criterios (
	idVGICriterios int IDENTITY(1,1) NOT NULL,
	idVGIDato int NOT NULL,
	idVGICInterconsultaItems int NULL,
	Valor int NULL,
	CONSTRAINT PK_vgi_Criterios PRIMARY KEY (idVGICriterios)
);


-- SIntegralH.dbo.vgi_Items definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.vgi_Items;

CREATE TABLE SIntegralH.dbo.vgi_Items (
	idItems int NOT NULL,
	Nombre nchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_vgi_Items PRIMARY KEY (idItems)
);


-- SIntegralH.dbo.CON_AgendaAuditoria definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaAuditoria;

CREATE TABLE SIntegralH.dbo.CON_AgendaAuditoria (
	idAuditoria int IDENTITY(1,1) NOT NULL,
	idAgenda int NOT NULL,
	idAgendaEstado int NOT NULL,
	idEfector int NOT NULL,
	idServicio int DEFAULT 0 NOT NULL,
	idProfesional int DEFAULT 0 NOT NULL,
	idEspecialidad int DEFAULT 0 NOT NULL,
	idConsultorio int DEFAULT 0 NOT NULL,
	idUsuario int NOT NULL,
	fecha datetime DEFAULT '0' NOT NULL,
	horaInicio char(5) COLLATE Modern_Spanish_CI_AS DEFAULT (1)/(1))/(1900 NOT NULL,
	horaFin char(5) COLLATE Modern_Spanish_CI_AS DEFAULT (1)/(1))/(1900 NOT NULL,
	duracion int DEFAULT 0 NOT NULL,
	reservados int DEFAULT 0 NOT NULL,
	maxSobreturnos int NOT NULL,
	citarPorBloques int DEFAULT 0 NOT NULL,
	fechaModificacion datetime NOT NULL,
	horaModificacion char(5) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_CON_AgendaAuditoria PRIMARY KEY (idAuditoria),
	CONSTRAINT FK_CON_AgendaAuditoria_CON_AgendaEstado FOREIGN KEY (idAgendaEstado) REFERENCES SIntegralH.dbo.CON_AgendaEstado(idAgendaEstado),
	CONSTRAINT FK_CON_AgendaAuditoria_CON_AgendaEstado1 FOREIGN KEY (idAgendaEstado) REFERENCES SIntegralH.dbo.CON_AgendaEstado(idAgendaEstado)
);


-- SIntegralH.dbo.CON_Consultorio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Consultorio;

CREATE TABLE SIntegralH.dbo.CON_Consultorio (
	idConsultorio int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idTipoConsultorio int DEFAULT 0 NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	Activo bit DEFAULT 1 NOT NULL,
	CONSTRAINT PK_CON_Consultorio PRIMARY KEY (idConsultorio),
	CONSTRAINT FK_CON_Consultorio_CON_TipoConsultorio FOREIGN KEY (idTipoConsultorio) REFERENCES SIntegralH.dbo.CON_ConsultorioTipo(idTipoConsultorio)
);


-- SIntegralH.dbo.CON_TurnoBloqueo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoBloqueo;

CREATE TABLE SIntegralH.dbo.CON_TurnoBloqueo (
	idTurnoBloqueo int IDENTITY(1,1) NOT NULL,
	idAgenda int NOT NULL,
	fechaTurno datetime NOT NULL,
	horaTurno char(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuarioBloqueo int NOT NULL,
	fechaBloqueo datetime NOT NULL,
	idUsuarioDesBloqueo int DEFAULT 0 NOT NULL,
	fechaDesBloqueo datetime DEFAULT '01/01/1900' NOT NULL,
	idMotivoBloqueo int NULL,
	CONSTRAINT PK_CON_TurnoBloqueo PRIMARY KEY (idTurnoBloqueo),
	CONSTRAINT FK__CON_Turno__idMot__4EDE7CE6 FOREIGN KEY (idMotivoBloqueo) REFERENCES SIntegralH.dbo.CON_MotivosDeBloqueo(idMotivoBloqueo)
);


-- SIntegralH.dbo.Guardia_Registros_Estados definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Estados;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Estados (
	id int IDENTITY(1,1) NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Guardia_Registros_Estados PRIMARY KEY (id),
	CONSTRAINT FK_Guardia_Registros_Estados_Guardia_Registros_Estados FOREIGN KEY (id) REFERENCES SIntegralH.dbo.Guardia_Registros_Estados(id)
);


-- SIntegralH.dbo.INT_Habitacion definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_Habitacion;

CREATE TABLE SIntegralH.dbo.INT_Habitacion (
	idHabitacion int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPiso int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	telefono varchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_INT_Habitacion PRIMARY KEY (idHabitacion),
	CONSTRAINT FK_INT_Habitacion_INT_Piso FOREIGN KEY (idPiso) REFERENCES SIntegralH.dbo.INT_Piso(idPiso)
);


-- SIntegralH.dbo.INT_Servicio definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_Servicio;

CREATE TABLE SIntegralH.dbo.INT_Servicio (
	idServicio int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_INT_Servicio PRIMARY KEY (idServicio),
	CONSTRAINT FK_INT_Servicio_INT_Servicio FOREIGN KEY (idServicio) REFERENCES SIntegralH.dbo.INT_Servicio(idServicio),
	CONSTRAINT FK_INT_Servicio_INT_Servicio1 FOREIGN KEY (idServicio) REFERENCES SIntegralH.dbo.INT_Servicio(idServicio)
);


-- SIntegralH.dbo.Sys_Medicamento definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Medicamento;

CREATE TABLE SIntegralH.dbo.Sys_Medicamento (
	idMedicamento int IDENTITY(1,1) NOT NULL,
	idMedicamentoRubro int NULL,
	nombre nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	unidad nvarchar(255) COLLATE Modern_Spanish_CI_AS NULL,
	necesitaVencimiento bit NULL,
	activo bit NULL,
	ultimaModificacion datetime NULL,
	CONSTRAINT PK_Sys_Medicamento_1 PRIMARY KEY (idMedicamento),
	CONSTRAINT FK_Sys_Medicamento_Sys_MedicamentoRubro FOREIGN KEY (idMedicamentoRubro) REFERENCES SIntegralH.dbo.Sys_MedicamentoRubro(idMedicamentoRubro)
);


-- SIntegralH.dbo.Sys_Menu definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Menu;

CREATE TABLE SIntegralH.dbo.Sys_Menu (
	idMenu int IDENTITY(1,1) NOT NULL,
	objeto nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idMenuSuperior int DEFAULT 0 NOT NULL,
	posicion int NOT NULL,
	icono varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	habilitado bit NOT NULL,
	url varchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	fechaCreacion datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioCreacion int DEFAULT 0 NOT NULL,
	fechaModificacion datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioModificacion int DEFAULT 0 NOT NULL,
	idModulo int DEFAULT 0 NOT NULL,
	esAccion bit DEFAULT 0 NULL,
	CONSTRAINT PK_Sys_Menu PRIMARY KEY (idMenu),
	CONSTRAINT FK_Sys_Menu_Sys_Modulo FOREIGN KEY (idModulo) REFERENCES SIntegralH.dbo.Sys_Modulo(idModulo)
);


-- SIntegralH.dbo.Sys_PacienteAntecedentesFamiliares definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_PacienteAntecedentesFamiliares;

CREATE TABLE SIntegralH.dbo.Sys_PacienteAntecedentesFamiliares (
	id int IDENTITY(1,1) NOT NULL,
	idPaciente int NULL,
	idParentesco int NULL,
	idCie10 int NULL,
	FechaCarga datetime NULL,
	idUsuarioCarga int NULL,
	CONSTRAINT PK_Sys_PacienteAntecedentesFamiliares PRIMARY KEY (id),
	CONSTRAINT FK_Sys_PacienteAntecedentesFamiliares_Sys_CIE10 FOREIGN KEY (idCie10) REFERENCES SIntegralH.dbo.Sys_CIE10(ID)
);


-- SIntegralH.dbo.Sys_Permiso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Permiso;

CREATE TABLE SIntegralH.dbo.Sys_Permiso (
	idPermiso int IDENTITY(1,1) NOT NULL,
	idEfector int DEFAULT 0 NOT NULL,
	idPerfil int DEFAULT 0 NOT NULL,
	idMenu int DEFAULT 0 NOT NULL,
	permiso nvarchar(1) COLLATE Modern_Spanish_CI_AS DEFAULT '0' NOT NULL,
	CONSTRAINT PK_Sys_Permiso PRIMARY KEY (idPermiso),
	CONSTRAINT FK_Sys_Permiso_Sys_Perfil FOREIGN KEY (idPerfil) REFERENCES SIntegralH.dbo.Sys_Perfil(idPerfil)
);
 CREATE NONCLUSTERED INDEX [_dta_index_Sys_Permiso_7_415340544__K3_K4_K5] ON SIntegralH.dbo.Sys_Permiso (  idPerfil ASC  , idMenu ASC  , permiso ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX [_dta_index_Sys_Permiso_7_415340544__K4_K5_K2_K3_1] ON SIntegralH.dbo.Sys_Permiso (  idMenu ASC  , permiso ASC  , idEfector ASC  , idPerfil ASC  )  
	 INCLUDE ( idPermiso ) 
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.Sys_Profesional definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Profesional;

CREATE TABLE SIntegralH.dbo.Sys_Profesional (
	idProfesional int IDENTITY(1,1) NOT NULL,
	idEfector int DEFAULT 0 NOT NULL,
	apellido nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoDocumento int NOT NULL,
	numeroDocumento int NOT NULL,
	matricula nvarchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '0' NOT NULL,
	idUsuario int NOT NULL,
	fechaModificacion datetime NOT NULL,
	activo bit NOT NULL,
	legajo varchar(10) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	codigoSISA varchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	NombreCompleto AS (([apellido]+', ')+[nombre]) NOT NULL,
	ApellidoyNombre AS (([apellido]+', ')+[nombre]) PERSISTED NOT NULL,
	idTipoProfesional int DEFAULT 0 NOT NULL,
	mail varchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	telefono varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CreatedBy nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CreatedOn datetime DEFAULT '19000101' NOT NULL,
	ModifiedBy nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	ModifiedOn datetime DEFAULT '19000101' NOT NULL,
	CONSTRAINT PK_Sys_Profesional PRIMARY KEY (idProfesional),
	CONSTRAINT FK_Sys_Profesional_Sys_TipoDocumento FOREIGN KEY (idTipoDocumento) REFERENCES SIntegralH.dbo.Sys_TipoDocumento(idTipoDocumento)
);


-- SIntegralH.dbo.Sys_Provincia definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Provincia;

CREATE TABLE SIntegralH.dbo.Sys_Provincia (
	idProvincia int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idPais int NOT NULL,
	codigoIndec varchar(100) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_SIH_Provincia PRIMARY KEY (idProvincia),
	CONSTRAINT FK_SIH_Provincia_SIH_Pais FOREIGN KEY (idPais) REFERENCES SIntegralH.dbo.Sys_Pais(idPais)
);
 CREATE NONCLUSTERED INDEX Provincia_nombre ON SIntegralH.dbo.Sys_Provincia (  nombre ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX Provincia_pais ON SIntegralH.dbo.Sys_Provincia (  idPais ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.Sys_RelEspecialidadTipoEspecialidad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelEspecialidadTipoEspecialidad;

CREATE TABLE SIntegralH.dbo.Sys_RelEspecialidadTipoEspecialidad (
	id int IDENTITY(1,1) NOT NULL,
	idEspecialidad int NOT NULL,
	idTipoEspecialidad int NOT NULL,
	CONSTRAINT IX_Sys_RelEspecialidadTipoEspecialidad UNIQUE (idEspecialidad,idTipoEspecialidad),
	CONSTRAINT PK_Sys_RelEspecialidadTipoEspecialidad PRIMARY KEY (id),
	CONSTRAINT FK_Sys_RelEspecialidadTipoEspecialidad_Sys_Especialidad FOREIGN KEY (idEspecialidad) REFERENCES SIntegralH.dbo.Sys_Especialidad(idEspecialidad),
	CONSTRAINT FK_Sys_RelEspecialidadTipoEspecialidad_Sys_TipoEspecialidad FOREIGN KEY (idTipoEspecialidad) REFERENCES SIntegralH.dbo.Sys_TipoEspecialidad(idTipoEspecialidad)
);


-- SIntegralH.dbo.Sys_RelEstadoMotivoNI definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelEstadoMotivoNI;

CREATE TABLE SIntegralH.dbo.Sys_RelEstadoMotivoNI (
	idRelEstadoMotivoNI int IDENTITY(1,1) NOT NULL,
	idEstado int NOT NULL,
	idMotivoNI int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_Sys_RelEstadoMotivoNI PRIMARY KEY (idRelEstadoMotivoNI),
	CONSTRAINT FK_Sys_RelEstadoMotivoNI_Sys_Estado FOREIGN KEY (idEstado) REFERENCES SIntegralH.dbo.Sys_Estado(idEstado)
);


-- SIntegralH.dbo.Sys_RelProfesionalEfector definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelProfesionalEfector;

CREATE TABLE SIntegralH.dbo.Sys_RelProfesionalEfector (
	idRelProfesionalEfector int IDENTITY(1,1) NOT NULL,
	idProfesional int DEFAULT 0 NOT NULL,
	idEfector int DEFAULT 0 NOT NULL,
	CreatedBy varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '0' NOT NULL,
	CreatedOn datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	ModifiedBy varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '0' NOT NULL,
	ModifiedOn datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_Sys_RelProfesionalEfector PRIMARY KEY (idRelProfesionalEfector),
	CONSTRAINT FK_Sys_RelProfesionalEfector_Sys_Profesional FOREIGN KEY (idProfesional) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional)
);


-- SIntegralH.dbo.Sys_RelServicioEfector definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelServicioEfector;

CREATE TABLE SIntegralH.dbo.Sys_RelServicioEfector (
	idRelServicioEfector int IDENTITY(1,1) NOT NULL,
	idServicio int DEFAULT 0 NOT NULL,
	idEfector int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_Sys_RelServicioEfector PRIMARY KEY (idRelServicioEfector),
	CONSTRAINT FK_Sys_RelServicioEfector_Sys_Servicio FOREIGN KEY (idServicio) REFERENCES SIntegralH.dbo.Sys_Servicio(idServicio)
);


-- SIntegralH.dbo.Sys_Usuario definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Usuario;

CREATE TABLE SIntegralH.dbo.Sys_Usuario (
	idUsuario int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPerfil int NOT NULL,
	apellido nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	legajo nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	username nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	password nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	activo bit NOT NULL,
	idUsuarioActualizacion int NOT NULL,
	fechaActualizacion datetime NOT NULL,
	firmaValidacion nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	email varchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	telefono varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	observacion varchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	documento int DEFAULT '0' NOT NULL,
	CONSTRAINT PK_Sys_Usuario PRIMARY KEY (idUsuario),
	CONSTRAINT FK_Sys_Usuario_Sys_Perfil FOREIGN KEY (idPerfil) REFERENCES SIntegralH.dbo.Sys_Perfil(idPerfil)
);


-- SIntegralH.dbo.Ubicaciones definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Ubicaciones;

CREATE TABLE SIntegralH.dbo.Ubicaciones (
	Codigo int IDENTITY(1,1) NOT NULL,
	Padre int NULL,
	Nombre varchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	NombreCorto varchar(200) COLLATE Modern_Spanish_CI_AS NULL,
	Interno bit DEFAULT 1 NOT NULL,
	Tipo int NOT NULL,
	Subtipo int NULL,
	Telefono varchar(200) COLLATE Modern_Spanish_CI_AS NULL,
	Despacho_Habilitado bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_Ubicaciones PRIMARY KEY (Codigo),
	CONSTRAINT FK_Ubicaciones_Ubicaciones FOREIGN KEY (Padre) REFERENCES SIntegralH.dbo.Ubicaciones(Codigo),
	CONSTRAINT FK_Ubicaciones_Ubicaciones_Subtipos FOREIGN KEY (Subtipo) REFERENCES SIntegralH.dbo.Ubicaciones_Subtipos(Codigo) ON UPDATE CASCADE,
	CONSTRAINT FK_Ubicaciones_Ubicaciones_Tipos FOREIGN KEY (Tipo) REFERENCES SIntegralH.dbo.Ubicaciones_Tipos(Codigo) ON UPDATE CASCADE
);


-- SIntegralH.dbo.Ubicaciones_Datos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Ubicaciones_Datos;

CREATE TABLE SIntegralH.dbo.Ubicaciones_Datos (
	ubicacion int NOT NULL,
	clave varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	valor varchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	CONSTRAINT PK_Ubicaciones_Datos PRIMARY KEY (ubicacion,clave),
	CONSTRAINT FK_Ubicaciones_Datos_Ubicaciones FOREIGN KEY (ubicacion) REFERENCES SIntegralH.dbo.Ubicaciones(Codigo)
);


-- SIntegralH.dbo.CON_Agenda definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Agenda;

CREATE TABLE SIntegralH.dbo.CON_Agenda (
	idAgenda int IDENTITY(1,1) NOT NULL,
	idAgendaEstado int DEFAULT 0 NOT NULL,
	idEfector int NOT NULL,
	idServicio int NOT NULL,
	idProfesional int NOT NULL,
	idTipoPrestacion int DEFAULT 0 NOT NULL,
	idEspecialidad int DEFAULT 0 NOT NULL,
	idConsultorio int DEFAULT 0 NOT NULL,
	fecha datetime DEFAULT '0' NOT NULL,
	duracion int DEFAULT 0 NOT NULL,
	horaInicio char(5) COLLATE Modern_Spanish_CI_AS DEFAULT (1)/(1))/(1900 NOT NULL,
	horaFin char(5) COLLATE Modern_Spanish_CI_AS DEFAULT (1)/(1))/(1900 NOT NULL,
	maximoSobreturnos int NOT NULL,
	porcentajeTurnosDia int DEFAULT 0 NOT NULL,
	porcentajeTurnosAnticipados int DEFAULT 0 NOT NULL,
	citarPorBloques bit DEFAULT 0 NOT NULL,
	cantidadInterconsulta int DEFAULT 0 NOT NULL,
	turnosDisponibles bit DEFAULT 1 NOT NULL,
	idMotivoInactivacion int DEFAULT '0' NULL,
	multiprofesional bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_CON_Agenda PRIMARY KEY (idAgenda),
	CONSTRAINT FK_CON_Agenda_CON_AgendaEstado FOREIGN KEY (idAgendaEstado) REFERENCES SIntegralH.dbo.CON_AgendaEstado(idAgendaEstado),
	CONSTRAINT FK_CON_Agenda_CON_Consultorio FOREIGN KEY (idConsultorio) REFERENCES SIntegralH.dbo.CON_Consultorio(idConsultorio),
	CONSTRAINT FK_CON_Agenda_CON_TipoPrestacion FOREIGN KEY (idTipoPrestacion) REFERENCES SIntegralH.dbo.CON_TipoPrestacion(idTipoPrestacion),
	CONSTRAINT FK_CON_Agenda_Sys_Efector FOREIGN KEY (idEfector) REFERENCES SIntegralH.dbo.Sys_Efector(idEfector),
	CONSTRAINT FK_CON_Agenda_Sys_Especialidad1 FOREIGN KEY (idEspecialidad) REFERENCES SIntegralH.dbo.Sys_Especialidad(idEspecialidad),
	CONSTRAINT FK_CON_Agenda_Sys_Profesional FOREIGN KEY (idProfesional) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional),
	CONSTRAINT FK_CON_Agenda_Sys_Servicio FOREIGN KEY (idServicio) REFERENCES SIntegralH.dbo.Sys_Servicio(idServicio)
);


-- SIntegralH.dbo.CON_AgendaBloqueo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaBloqueo;

CREATE TABLE SIntegralH.dbo.CON_AgendaBloqueo (
	idBloqueo int IDENTITY(1,1) NOT NULL,
	idAgenda int NOT NULL,
	idUsuario int NOT NULL,
	fechaActivacion datetime NOT NULL,
	agendaActivada bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_CON_AgendaBloqueo PRIMARY KEY (idBloqueo),
	CONSTRAINT FK_CON_AgendaBloqueo_CON_Agenda FOREIGN KEY (idAgenda) REFERENCES SIntegralH.dbo.CON_Agenda(idAgenda)
);


-- SIntegralH.dbo.CON_AgendaGrupal definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaGrupal;

CREATE TABLE SIntegralH.dbo.CON_AgendaGrupal (
	idAgendaGrupal int IDENTITY(1,1) NOT NULL,
	idAgendaEstado int DEFAULT 1 NOT NULL,
	idEfector int NOT NULL,
	idTematica int NOT NULL,
	tematicaOtra varchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NULL,
	idTipoActividadGrupal int NOT NULL,
	tipoActividadGrupalOtro varchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NULL,
	idLugarActividadGrupal int NOT NULL,
	lugarActividadGrupalOtro varchar(200) COLLATE Modern_Spanish_CI_AS DEFAULT '' NULL,
	fecha datetime NOT NULL,
	horaInicio varchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	horaFin varchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idMotivoInactivacion int NULL,
	cantidadAsistentes int DEFAULT 0 NULL,
	otrosOrganismos varchar(200) COLLATE Modern_Spanish_CI_AS NULL,
	idConsultorio int NULL,
	CreatedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CreatedOn datetime NULL,
	ModifiedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ModifiedOn datetime NULL,
	resumenActividad varchar(6000) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_CON_AgendaGrupal PRIMARY KEY (idAgendaGrupal),
	CONSTRAINT FK_CON_AgendaGrupal_CON_AgendaEstado FOREIGN KEY (idAgendaEstado) REFERENCES SIntegralH.dbo.CON_AgendaEstado(idAgendaEstado),
	CONSTRAINT FK_CON_AgendaGrupal_CON_Consultorio FOREIGN KEY (idConsultorio) REFERENCES SIntegralH.dbo.CON_Consultorio(idConsultorio),
	CONSTRAINT FK_CON_AgendaGrupal_CON_LugarActividadGrupal FOREIGN KEY (idLugarActividadGrupal) REFERENCES SIntegralH.dbo.CON_LugarActividadGrupal(idLugarActividadGrupal),
	CONSTRAINT FK_CON_AgendaGrupal_CON_MotivoInactivacionAgenda FOREIGN KEY (idMotivoInactivacion) REFERENCES SIntegralH.dbo.CON_MotivoInactivacionAgenda(idMotivoInactivacion),
	CONSTRAINT FK_CON_AgendaGrupal_CON_Tematica FOREIGN KEY (idTematica) REFERENCES SIntegralH.dbo.CON_Tematica(idTematica),
	CONSTRAINT FK_CON_AgendaGrupal_CON_TipoActividadGrupal FOREIGN KEY (idTipoActividadGrupal) REFERENCES SIntegralH.dbo.CON_TipoActividadGrupal(idTipoActividadGrupal),
	CONSTRAINT FK_CON_AgendaGrupal_Sys_Efector FOREIGN KEY (idEfector) REFERENCES SIntegralH.dbo.Sys_Efector(idEfector)
);


-- SIntegralH.dbo.CON_AgendaGrupalOrganismo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaGrupalOrganismo;

CREATE TABLE SIntegralH.dbo.CON_AgendaGrupalOrganismo (
	idAgendaGrupalOrganismo int IDENTITY(1,1) NOT NULL,
	idAgendaGrupal int NOT NULL,
	idOrganismo int NOT NULL,
	CONSTRAINT PK_CON_AgendaGrupalOrganismo PRIMARY KEY (idAgendaGrupalOrganismo),
	CONSTRAINT FK_CON_AgendaGrupalOrganismo_CON_AgendaGrupal FOREIGN KEY (idAgendaGrupal) REFERENCES SIntegralH.dbo.CON_AgendaGrupal(idAgendaGrupal)
);


-- SIntegralH.dbo.CON_AgendaGrupalProfesional definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaGrupalProfesional;

CREATE TABLE SIntegralH.dbo.CON_AgendaGrupalProfesional (
	idAgendaGrupalProfesional int IDENTITY(1,1) NOT NULL,
	idAgendaGrupal int NOT NULL,
	idProfesional int NOT NULL,
	CONSTRAINT PK_CON_AgendaGrupalProfesional PRIMARY KEY (idAgendaGrupalProfesional),
	CONSTRAINT FK_CON_AgendaGrupalProfesional_CON_AgendaGrupal FOREIGN KEY (idAgendaGrupal) REFERENCES SIntegralH.dbo.CON_AgendaGrupal(idAgendaGrupal),
	CONSTRAINT FK_CON_AgendaGrupalProfesional_Sys_Profesional FOREIGN KEY (idProfesional) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional)
);


-- SIntegralH.dbo.CON_AgendaProfesional definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaProfesional;

CREATE TABLE SIntegralH.dbo.CON_AgendaProfesional (
	idAgendaProfesional int IDENTITY(1,1) NOT NULL,
	idAgenda int DEFAULT 0 NOT NULL,
	idProfesional int DEFAULT 0 NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	CreatedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CreatedOn datetime NULL,
	ModifiedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ModifiedOn datetime NULL,
	idEspecialidad int NULL,
	CONSTRAINT PK_CON_AgendaProfesional1 PRIMARY KEY (idAgendaProfesional),
	CONSTRAINT FK_CON_AgendaProfesional_CON_Agenda FOREIGN KEY (idAgenda) REFERENCES SIntegralH.dbo.CON_Agenda(idAgenda),
	CONSTRAINT FK_CON_AgendaProfesional_Sys_Profesional FOREIGN KEY (idProfesional) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional),
	CONSTRAINT FK__CON_Agend__idEsp__63DB307A FOREIGN KEY (idEspecialidad) REFERENCES SIntegralH.dbo.Sys_Especialidad(idEspecialidad)
);


-- SIntegralH.dbo.CON_TurnoReservaInterconsulta definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoReservaInterconsulta;

CREATE TABLE SIntegralH.dbo.CON_TurnoReservaInterconsulta (
	idInterconsulta int IDENTITY(1,1) NOT NULL,
	idAgenda int NOT NULL,
	idEfector int NOT NULL,
	horaTurno char(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	reservaHasta datetime NOT NULL,
	CONSTRAINT PK_CON_TurnoReservaInterconsulta PRIMARY KEY (idInterconsulta),
	CONSTRAINT FK_CON_TurnoReservaInterconsulta_CON_Agenda FOREIGN KEY (idAgenda) REFERENCES SIntegralH.dbo.CON_Agenda(idAgenda)
);


-- SIntegralH.dbo.INT_Cama definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_Cama;

CREATE TABLE SIntegralH.dbo.INT_Cama (
	idCama int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idHabitacion int NOT NULL,
	idServicioInternacion int DEFAULT 1 NOT NULL,
	nombre varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoCama int DEFAULT 0 NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int DEFAULT 2 NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	servicioCamaPrestada nvarchar(30) COLLATE Modern_Spanish_CI_AS NULL,
	idServicioCamaPrestada int NULL,
	CONSTRAINT PK_INT_Cama PRIMARY KEY (idCama),
	CONSTRAINT FK_INT_Cama_INT_Habitacion FOREIGN KEY (idHabitacion) REFERENCES SIntegralH.dbo.INT_Habitacion(idHabitacion),
	CONSTRAINT FK_INT_Cama_INT_TipoCama FOREIGN KEY (idTipoCama) REFERENCES SIntegralH.dbo.INT_TipoCama(idTipoCama),
	CONSTRAINT FK__INT_Cama__idServ__34FEAF52 FOREIGN KEY (idServicioInternacion) REFERENCES SIntegralH.dbo.INT_Servicio(idServicio),
	CONSTRAINT FK__INT_Cama__idServ__35F2D38B FOREIGN KEY (idServicioInternacion) REFERENCES SIntegralH.dbo.INT_Servicio(idServicio)
);


-- SIntegralH.dbo.Sys_Paciente definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Paciente;

CREATE TABLE SIntegralH.dbo.Sys_Paciente (
	idPaciente int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	historiaClinica int DEFAULT 0 NOT NULL,
	apellido nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	nombre nvarchar(100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	numeroDocumento int NOT NULL,
	idSexo int NOT NULL,
	fechaNacimiento datetime NOT NULL,
	idEstado int DEFAULT 0 NOT NULL,
	idMotivoNI int DEFAULT 0 NOT NULL,
	idPais int NOT NULL,
	idProvincia int NOT NULL,
	idNivelInstruccion int NOT NULL,
	idSituacionLaboral int NOT NULL,
	idProfesion int NOT NULL,
	idOcupacion int NOT NULL,
	calle nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	numero int NOT NULL,
	piso nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	departamento nvarchar(10) COLLATE Modern_Spanish_CI_AS NOT NULL,
	manzana nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idBarrio int NOT NULL,
	idLocalidad int DEFAULT 0 NOT NULL,
	idDepartamento int DEFAULT 0 NOT NULL,
	idProvinciaDomicilio int NOT NULL,
	referencia nvarchar(200) COLLATE Modern_Spanish_CI_AS NOT NULL,
	informacionContacto nvarchar(800) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	cronico bit DEFAULT 0 NOT NULL,
	idObraSocial int NOT NULL,
	idUsuario int NOT NULL,
	fechaAlta datetime NOT NULL,
	fechaDefuncion datetime NOT NULL,
	fechaUltimaActualizacion datetime NOT NULL,
	idEstadoCivil int DEFAULT 0 NOT NULL,
	activo bit DEFAULT 1 NOT NULL,
	idEtnia int DEFAULT 0 NOT NULL,
	idPoblacion int DEFAULT 0 NOT NULL,
	idIdioma int DEFAULT 0 NOT NULL,
	otroBarrio nvarchar(150) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	camino nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	campo nvarchar(100) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	esUrbano bit DEFAULT '1' NOT NULL,
	lote nvarchar(10) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	parcela nvarchar(10) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	edificio varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	fechaAltaObraSocial datetime NULL,
	numeroAfiliado varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	numeroExtranjero varchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	telefonoFijo nvarchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	telefonoCelular nvarchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	email nvarchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	latitud nvarchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	longitud nvarchar(20) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_Sys_Paciente PRIMARY KEY (idPaciente),
	CONSTRAINT FK_Sys_Paciente_Sys_Estado FOREIGN KEY (idEstado) REFERENCES SIntegralH.dbo.Sys_Estado(idEstado),
	CONSTRAINT FK_Sys_Paciente_Sys_EstadoCivil FOREIGN KEY (idEstadoCivil) REFERENCES SIntegralH.dbo.Sys_EstadoCivil(idEstadoCivil),
	CONSTRAINT FK_Sys_Paciente_Sys_MotivoNI FOREIGN KEY (idMotivoNI) REFERENCES SIntegralH.dbo.Sys_MotivoNI(idMotivoNI),
	CONSTRAINT FK_Sys_Paciente_Sys_NivelInstruccion1 FOREIGN KEY (idNivelInstruccion) REFERENCES SIntegralH.dbo.Sys_NivelInstruccion(idNivelInstruccion),
	CONSTRAINT FK_Sys_Paciente_Sys_Ocupacion FOREIGN KEY (idOcupacion) REFERENCES SIntegralH.dbo.Sys_Ocupacion(idOcupacion),
	CONSTRAINT FK_Sys_Paciente_Sys_Pais FOREIGN KEY (idPais) REFERENCES SIntegralH.dbo.Sys_Pais(idPais),
	CONSTRAINT FK_Sys_Paciente_Sys_Profesion FOREIGN KEY (idProfesion) REFERENCES SIntegralH.dbo.Sys_Profesion(idProfesion),
	CONSTRAINT FK_Sys_Paciente_Sys_Provincia FOREIGN KEY (idProvincia) REFERENCES SIntegralH.dbo.Sys_Provincia(idProvincia),
	CONSTRAINT FK_Sys_Paciente_Sys_Provincia1 FOREIGN KEY (idProvinciaDomicilio) REFERENCES SIntegralH.dbo.Sys_Provincia(idProvincia),
	CONSTRAINT FK_Sys_Paciente_Sys_Sexo FOREIGN KEY (idSexo) REFERENCES SIntegralH.dbo.Sys_Sexo(idSexo),
	CONSTRAINT FK_Sys_Paciente_Sys_SituacionLaboral FOREIGN KEY (idSituacionLaboral) REFERENCES SIntegralH.dbo.Sys_SituacionLaboral(idSituacionLaboral)
);
 CREATE NONCLUSTERED INDEX Paciente_Apellido ON SIntegralH.dbo.Sys_Paciente (  apellido ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX Paciente_Doc ON SIntegralH.dbo.Sys_Paciente (  numeroDocumento ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX Paciente_Sexo ON SIntegralH.dbo.Sys_Paciente (  idSexo ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX Paciente_idPaciente ON SIntegralH.dbo.Sys_Paciente (  idPaciente ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.Sys_Parentesco definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_Parentesco;

CREATE TABLE SIntegralH.dbo.Sys_Parentesco (
	idParentesco int IDENTITY(1,1) NOT NULL,
	nombre nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	apellido nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTipoDocumento int NOT NULL,
	numeroDocumento int NOT NULL,
	fechaNacimiento datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idProvincia int DEFAULT 0 NOT NULL,
	idPais int DEFAULT 0 NOT NULL,
	idSituacionLaboral int DEFAULT 0 NOT NULL,
	idNivelInstruccion int DEFAULT 0 NOT NULL,
	idProfesion int DEFAULT 0 NOT NULL,
	idPaciente int NOT NULL,
	tipoParentesco nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idUsuario int NOT NULL,
	fechaModificacion datetime NOT NULL,
	idAntecedente int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_SIH_Parentesco PRIMARY KEY (idParentesco),
	CONSTRAINT FK_SIH_Parentesco_SIH_NivelInstruccion FOREIGN KEY (idNivelInstruccion) REFERENCES SIntegralH.dbo.Sys_NivelInstruccion(idNivelInstruccion),
	CONSTRAINT FK_SIH_Parentesco_SIH_SituacionLaboral FOREIGN KEY (idSituacionLaboral) REFERENCES SIntegralH.dbo.Sys_SituacionLaboral(idSituacionLaboral),
	CONSTRAINT FK_SIH_Parentesco_SIH_TipoDocumento FOREIGN KEY (idTipoDocumento) REFERENCES SIntegralH.dbo.Sys_TipoDocumento(idTipoDocumento),
	CONSTRAINT FK_Sys_Parentesco_Sys_Paciente FOREIGN KEY (idParentesco) REFERENCES SIntegralH.dbo.Sys_Parentesco(idParentesco),
	CONSTRAINT FK_Sys_Parentesco_Sys_Pais FOREIGN KEY (idPais) REFERENCES SIntegralH.dbo.Sys_Pais(idPais),
	CONSTRAINT FK_Sys_Parentesco_Sys_Parentesco FOREIGN KEY (idParentesco) REFERENCES SIntegralH.dbo.Sys_Parentesco(idParentesco),
	CONSTRAINT FK_Sys_Parentesco_Sys_Profesion FOREIGN KEY (idProfesion) REFERENCES SIntegralH.dbo.Sys_Profesion(idProfesion),
	CONSTRAINT FK_Sys_Parentesco_Sys_Provincia FOREIGN KEY (idProvincia) REFERENCES SIntegralH.dbo.Sys_Provincia(idProvincia)
);


-- SIntegralH.dbo.Sys_RelAntecedentePaciente definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelAntecedentePaciente;

CREATE TABLE SIntegralH.dbo.Sys_RelAntecedentePaciente (
	idRelAntecedentePaciente int IDENTITY(1,1) NOT NULL,
	idAntecedente int NULL,
	idPaciente int NULL,
	idClasificacion int NULL,
	CONSTRAINT PK_Sys_RelAntecedentePaciente PRIMARY KEY (idRelAntecedentePaciente),
	CONSTRAINT FK_Sys_RelAntecedentePaciente_Sys_Antecedente FOREIGN KEY (idAntecedente) REFERENCES SIntegralH.dbo.Sys_Antecedente(idAntecedente),
	CONSTRAINT FK_Sys_RelAntecedentePaciente_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.Sys_RelHistoriaClinicaEfector definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelHistoriaClinicaEfector;

CREATE TABLE SIntegralH.dbo.Sys_RelHistoriaClinicaEfector (
	idRelHistoriaClinicaEfector int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPaciente int NOT NULL,
	historiaClinica int NOT NULL,
	idUsuarioRegistro varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_Sys_RelHistoriaClinicaEfector PRIMARY KEY (idRelHistoriaClinicaEfector),
	CONSTRAINT FK_Sys_RelHistoriaClinicaEfector_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);
 CREATE NONCLUSTERED INDEX PK_HIstoriaClinica ON SIntegralH.dbo.Sys_RelHistoriaClinicaEfector (  historiaClinica ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX PK_idEfector ON SIntegralH.dbo.Sys_RelHistoriaClinicaEfector (  idPaciente ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX PK_idPaciente ON SIntegralH.dbo.Sys_RelHistoriaClinicaEfector (  idPaciente ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.Sys_RelPacienteObraSocial definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_RelPacienteObraSocial;

CREATE TABLE SIntegralH.dbo.Sys_RelPacienteObraSocial (
	idRelPacienteObraSocial int IDENTITY(1,1) NOT NULL,
	idPaciente int NOT NULL,
	idObraSocial int NOT NULL,
	numeroAfiliado varchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaAlta datetime NOT NULL,
	CONSTRAINT PK_Sys_RelPacienteObraSocial PRIMARY KEY (idRelPacienteObraSocial),
	CONSTRAINT FK_Sys_RelPacienteObraSocial_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.CON_AgendaGrupalPaciente definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_AgendaGrupalPaciente;

CREATE TABLE SIntegralH.dbo.CON_AgendaGrupalPaciente (
	idAgendaGrupalPaciente int IDENTITY(1,1) NOT NULL,
	idAgendaGrupal int NOT NULL,
	idPaciente int NOT NULL,
	asistio bit DEFAULT 0 NOT NULL,
	CreatedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CreatedOn datetime NULL,
	ModifiedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ModifiedOn datetime NULL,
	CONSTRAINT PK_CON_AgendaGrupalPaciente PRIMARY KEY (idAgendaGrupalPaciente),
	CONSTRAINT FK_CON_AgendaGrupalPaciente_CON_AgendaGrupal FOREIGN KEY (idAgendaGrupal) REFERENCES SIntegralH.dbo.CON_AgendaGrupal(idAgendaGrupal),
	CONSTRAINT FK_CON_AgendaGrupalPaciente_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.CON_Consulta definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Consulta;

CREATE TABLE SIntegralH.dbo.CON_Consulta (
	idConsulta int IDENTITY(1,1) NOT NULL,
	idEfector int NULL,
	fecha datetime NULL,
	hora nchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	idPaciente int NULL,
	idEspecialidad int NULL,
	idProfesional int NULL,
	motivoConsulta nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	informeConsulta nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	idDerivadoPor int NULL,
	idDerivadoHacia int NULL,
	idTipoPrestacion int NULL,
	idObraSocial int NULL,
	idUsuarioRegistro int NULL,
	fechaRegistro datetime NULL,
	idTurno int DEFAULT 0 NOT NULL,
	peso decimal(5,2) NULL,
	talla decimal(5,2) NULL,
	tAS int NULL,
	tAD decimal(18,6) NULL,
	imc decimal(5,2) NULL,
	perimetroCefalico decimal(5,2) NULL,
	riesgoCardiovascular int NULL,
	idProgramaOdontologia int DEFAULT '0' NOT NULL,
	primerConsultaOdontologia int DEFAULT '0' NOT NULL,
	idEquipo int NULL,
	CONSTRAINT PK_CON_Consulta PRIMARY KEY (idConsulta),
	CONSTRAINT FK_CON_Consulta_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente),
	CONSTRAINT FK_CON_Consulta_Sys_Profesional FOREIGN KEY (idProfesional) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional)
);
 CREATE NONCLUSTERED INDEX IDX_Consulta_idTurno ON SIntegralH.dbo.CON_Consulta (  idTurno ASC  )  
	 INCLUDE ( idConsulta ) 
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.CON_ConsultaDiagnostico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_ConsultaDiagnostico;

CREATE TABLE SIntegralH.dbo.CON_ConsultaDiagnostico (
	idConsultaDiagnostico int IDENTITY(1,1) NOT NULL,
	idEfector int NULL,
	idConsulta int NULL,
	principal bit NULL,
	CODCIE10 int NULL,
	PrimerConsulta int DEFAULT 0 NOT NULL,
	idNivelDeAbordaje int NULL,
	idTipoPrestacionSaludMental int NULL,
	idTiempoInsumido int NULL,
	idDemanda int NULL,
	RecursoHumano varchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_CON_ConsultaDiagnostico PRIMARY KEY (idConsultaDiagnostico),
	CONSTRAINT FK_CON_ConsultaDiagnostico_CON_Consulta FOREIGN KEY (idConsulta) REFERENCES SIntegralH.dbo.CON_Consulta(idConsulta),
	CONSTRAINT FK_CON_ConsultaDiagnostico_Sys_CIE10 FOREIGN KEY (CODCIE10) REFERENCES SIntegralH.dbo.Sys_CIE10(ID)
);
 CREATE NONCLUSTERED INDEX IDX_idConsulta ON SIntegralH.dbo.CON_ConsultaDiagnostico (  idConsulta ASC  )  
	 INCLUDE ( CODCIE10 ) 
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.CON_ConsultaMedicamento definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_ConsultaMedicamento;

CREATE TABLE SIntegralH.dbo.CON_ConsultaMedicamento (
	idConsultaMedicamento int IDENTITY(1,1) NOT NULL,
	idEfector int NULL,
	idConsulta int NULL,
	idMedicamento int NULL,
	CONSTRAINT PK_CON_ConsultaMedicamento PRIMARY KEY (idConsultaMedicamento),
	CONSTRAINT FK_CON_ConsultaMedicamento_CON_Consulta FOREIGN KEY (idConsulta) REFERENCES SIntegralH.dbo.CON_Consulta(idConsulta)
);


-- SIntegralH.dbo.CON_Turno definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_Turno;

CREATE TABLE SIntegralH.dbo.CON_Turno (
	idTurno int IDENTITY(1,1) NOT NULL,
	idAgenda int NOT NULL,
	idTurnoEstado int NOT NULL,
	idUsuario int NOT NULL,
	idPaciente int NOT NULL,
	fecha datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	hora char(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	sobreturno bit DEFAULT 0 NOT NULL,
	idTipoTurno int DEFAULT 0 NOT NULL,
	idObraSocial int DEFAULT 0 NOT NULL,
	idTurnoAcompaniante int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_CON_Turno PRIMARY KEY (idTurno),
	CONSTRAINT FK_CON_Turno_CON_Agenda FOREIGN KEY (idAgenda) REFERENCES SIntegralH.dbo.CON_Agenda(idAgenda),
	CONSTRAINT FK_CON_Turno_CON_TurnoEstado FOREIGN KEY (idTurnoEstado) REFERENCES SIntegralH.dbo.CON_TurnoEstado(idTurnoEstado),
	CONSTRAINT FK_CON_Turnos_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.CON_TurnoAsistencia definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoAsistencia;

CREATE TABLE SIntegralH.dbo.CON_TurnoAsistencia (
	idAsistencia int IDENTITY(1,1) NOT NULL,
	idTurno int NOT NULL,
	idUsuario int NOT NULL,
	fechaAsistencia datetime NOT NULL,
	CONSTRAINT PK_CON_TurnoAsistencia PRIMARY KEY (idAsistencia),
	CONSTRAINT FK_CON_TurnoAsistencia_CON_Turno FOREIGN KEY (idTurno) REFERENCES SIntegralH.dbo.CON_Turno(idTurno)
);


-- SIntegralH.dbo.CON_TurnoAuditoria definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoAuditoria;

CREATE TABLE SIntegralH.dbo.CON_TurnoAuditoria (
	idTurnoAuditoria int IDENTITY(1,1) NOT NULL,
	idTurno int NOT NULL,
	idTurnoEstado int NOT NULL,
	idUsuario int NOT NULL,
	idServicio int DEFAULT 0 NOT NULL,
	idProfesional int DEFAULT 0 NOT NULL,
	idEspecialidad int DEFAULT 0 NOT NULL,
	idConsultorio int DEFAULT 0 NOT NULL,
	fecha datetime NOT NULL,
	hora char(8) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fechaModificacion datetime NOT NULL,
	horaModificacion char(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idPaciente int DEFAULT 0 NOT NULL,
	CONSTRAINT PK_CON_TurnoAuditoria PRIMARY KEY (idTurnoAuditoria),
	CONSTRAINT FK_CON_TurnoAuditoria_CON_Turno FOREIGN KEY (idTurno) REFERENCES SIntegralH.dbo.CON_Turno(idTurno),
	CONSTRAINT FK_CON_TurnoAuditoria_CON_TurnoEstado1 FOREIGN KEY (idTurnoEstado) REFERENCES SIntegralH.dbo.CON_TurnoEstado(idTurnoEstado)
);


-- SIntegralH.dbo.CON_TurnoRecita definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoRecita;

CREATE TABLE SIntegralH.dbo.CON_TurnoRecita (
	idRecita int IDENTITY(1,1) NOT NULL,
	idPaciente int NOT NULL,
	idTurnoAnterior int NOT NULL,
	idAgendaAnterior int NOT NULL,
	fechaAnterior datetime NOT NULL,
	horaAnterior char(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	idTurnoActual int NOT NULL,
	idUsuario int NOT NULL,
	fechaRecita datetime NOT NULL,
	CONSTRAINT PK_CON_TurnoRecita PRIMARY KEY (idRecita),
	CONSTRAINT FK_CON_TurnoRecita_CON_Turno FOREIGN KEY (idTurnoAnterior) REFERENCES SIntegralH.dbo.CON_Turno(idTurno),
	CONSTRAINT FK_CON_TurnoRecita_CON_Turno1 FOREIGN KEY (idTurnoActual) REFERENCES SIntegralH.dbo.CON_Turno(idTurno),
	CONSTRAINT FK_CON_TurnoRecita_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.CON_TurnoReserva definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.CON_TurnoReserva;

CREATE TABLE SIntegralH.dbo.CON_TurnoReserva (
	idReserva int IDENTITY(1,1) NOT NULL,
	idUsuario int NOT NULL,
	idPaciente int NOT NULL,
	idTurno int NOT NULL,
	reservaHasta datetime NOT NULL,
	cofirmoTurno bit DEFAULT 0 NOT NULL,
	CONSTRAINT PK_CON_TurnoReserva PRIMARY KEY (idReserva),
	CONSTRAINT FK_CON_TurnosReserva_CON_Turno FOREIGN KEY (idTurno) REFERENCES SIntegralH.dbo.CON_Turno(idTurno),
	CONSTRAINT FK_CON_TurnosReserva_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente),
	CONSTRAINT FK_CON_TurnosReserva_Sys_Usuario FOREIGN KEY (idUsuario) REFERENCES SIntegralH.dbo.Sys_Usuario(idUsuario)
);


-- SIntegralH.dbo.Guardia_Registros definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros;

CREATE TABLE SIntegralH.dbo.Guardia_Registros (
	id int IDENTITY(1,1) NOT NULL,
	idEfector int NULL,
	tipo_guardia bit NOT NULL,
	historia int NOT NULL,
	ingreso_fechaHora datetime NULL,
	ingreso_tipo int NULL,
	atencion_fechaHora datetime NULL,
	egreso_fechaHora datetime NULL,
	egreso_tipo int NULL,
	egreso_ubicacion int NULL,
	clasificacion int NOT NULL,
	medicoCabecera varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	motivoConsulta varchar(MAX) COLLATE Modern_Spanish_CI_AS NOT NULL,
	datosEnfermeria varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	interrogatorio varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	evolucionEnfermeria varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	medicoResponsable int NULL,
	evolucionMedica varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	diagnosticoPresuntivo varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	diagnosticoDefinitivo varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	diagnosticoDefinitivo_CIE10 int NULL,
	observaciones varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	estado_actual int NOT NULL,
	estado_ubicacion int NULL,
	estado_turno int NULL,
	estado_turnoLlamado bit NULL,
	turnoLlamado_fechaHora datetime NULL,
	recuperoFinancieroPrinted bit NULL,
	c2 bit NULL,
	presentaCarnetVacunacion bit NULL,
	vacunacionCompleta bit NULL,
	planNacer bit NULL,
	planNacerPosta bit NULL,
	planNacerInternacion bit NULL,
	audit_ingreso_fechaHora datetime NULL,
	audit_atencion_fechaHora datetime NULL,
	audit_egreso_fechaHora datetime NULL,
	CONSTRAINT PK_Guardia_Registros PRIMARY KEY (id),
	CONSTRAINT FK_Guardia_Registros_Guardia_Registros_Estados FOREIGN KEY (estado_actual) REFERENCES SIntegralH.dbo.Guardia_Registros_Estados(id),
	CONSTRAINT FK_Guardia_Registros_Guardia_TiposEgresos FOREIGN KEY (egreso_tipo) REFERENCES SIntegralH.dbo.Guardia_TiposEgresos(id),
	CONSTRAINT FK_Guardia_Registros_Guardia_TiposIngreso FOREIGN KEY (ingreso_tipo) REFERENCES SIntegralH.dbo.Guardia_TiposIngreso(id),
	CONSTRAINT FK_Guardia_Registros_Sys_Paciente FOREIGN KEY (historia) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente),
	CONSTRAINT FK_Guardia_Registros_Sys_Profesional FOREIGN KEY (medicoResponsable) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional),
	CONSTRAINT FK_Guardia_Registros_Ubicaciones FOREIGN KEY (estado_ubicacion) REFERENCES SIntegralH.dbo.Ubicaciones(Codigo)
);


-- SIntegralH.dbo.Guardia_Registros_Diagnosticos_Cie10 definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Registros_Diagnosticos_Cie10;

CREATE TABLE SIntegralH.dbo.Guardia_Registros_Diagnosticos_Cie10 (
	id int IDENTITY(1,1) NOT NULL,
	idRegistroGuardia int NULL,
	idEfector int NULL,
	tipoDiagnostico int NULL,
	idCie10 int NULL,
	fecha datetime NULL,
	audit_user int NOT NULL,
	primeraVez int NULL,
	diagnosticoManual varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_Guardia_Registro_Cie10 PRIMARY KEY (id),
	CONSTRAINT FK_Guardia_Registros_Diagnosticos_Cie10_Guardia_Registros FOREIGN KEY (idRegistroGuardia) REFERENCES SIntegralH.dbo.Guardia_Registros(id) ON DELETE CASCADE ON UPDATE CASCADE,
	CONSTRAINT FK_Guardia_Registros_Diagnosticos_Cie10_Sys_CIE101 FOREIGN KEY (idCie10) REFERENCES SIntegralH.dbo.Sys_CIE10(ID)
);


-- SIntegralH.dbo.Guardia_Triage definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Guardia_Triage;

CREATE TABLE SIntegralH.dbo.Guardia_Triage (
	id int IDENTITY(1,1) NOT NULL,
	registroGuardia int NOT NULL,
	idEfector int NULL,
	fechaHora datetime NOT NULL,
	tensionArterial varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	frecuenciaCardiaca int NULL,
	frecuenciaRespiratoria int NULL,
	temperatura float NULL,
	saturacionOxigeno int NULL,
	glasgow_ocular int NULL,
	glasgow_verbal int NULL,
	glasgow_motor int NULL,
	peso float NULL,
	pupilas_tamano varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	pupilas_reactividad varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	pupilas_simetria varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	sensorio varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	sibilancia varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	muscAccesorio varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ingresoAlimentacionCant varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ingresoAlimentacionTipo varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ingresoSolucion varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ingresoOtros varchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	egresoDepos varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	egresoOrina varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	egresoVomito varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	egresoSng varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	egresoOtros varchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	observaciones varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	audit_user int NULL,
	escalaDelDolor int NULL,
	idClasificacion int NULL,
	triage bit DEFAULT 0 NULL,
	CONSTRAINT PK_Guardia_Triage PRIMARY KEY (id),
	CONSTRAINT FK_Guardia_Enfermeria_Guardia_Registros FOREIGN KEY (registroGuardia) REFERENCES SIntegralH.dbo.Guardia_Registros(id)
);


-- SIntegralH.dbo.INT_BloqueoCama definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_BloqueoCama;

CREATE TABLE SIntegralH.dbo.INT_BloqueoCama (
	idBloqueoCama int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idCama int NOT NULL,
	idMotivoBloqueo int NOT NULL,
	fechaDesde datetime NOT NULL,
	fechaHasta datetime NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_INT_BloqueoCama PRIMARY KEY (idBloqueoCama),
	CONSTRAINT FK_INT_BloqueoCama_INT_Cama FOREIGN KEY (idCama) REFERENCES SIntegralH.dbo.INT_Cama(idCama),
	CONSTRAINT FK__INT_Bloqu__idMot__322242A7 FOREIGN KEY (idMotivoBloqueo) REFERENCES SIntegralH.dbo.INT_MotivoBloqueo(idMotivoBloqueo),
	CONSTRAINT FK__INT_Bloqu__idMot__331666E0 FOREIGN KEY (idMotivoBloqueo) REFERENCES SIntegralH.dbo.INT_MotivoBloqueo(idMotivoBloqueo)
);


-- SIntegralH.dbo.INT_Ingreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_Ingreso;

CREATE TABLE SIntegralH.dbo.INT_Ingreso (
	idIngreso int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPaciente int NOT NULL,
	idObraSocial int NOT NULL,
	edadAnios int NOT NULL,
	edadMeses int DEFAULT 0 NOT NULL,
	edadDias int DEFAULT 0 NOT NULL,
	sexo nvarchar(1) COLLATE Modern_Spanish_CI_AS NOT NULL,
	fecha datetime NOT NULL,
	hora varchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	idNivelInstruccion int NOT NULL,
	idSituacionLaboral int NOT NULL,
	idOcupacion int NOT NULL,
	idTipoIngreso int NOT NULL,
	idServicio int DEFAULT 1 NOT NULL,
	idMedicoSolicitante int DEFAULT 0 NOT NULL,
	motivoIngreso varchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idMovimientoActual int DEFAULT 0 NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	fechaEgreso datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	horaEgreso varchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idMotivoEgreso int DEFAULT 0 NOT NULL,
	idUsuarioEgreso int DEFAULT 0 NOT NULL,
	fechaRegistroEgreso datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idEfectorSolicitante int DEFAULT 0 NOT NULL,
	otroEfectorSolicitante nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT N'''' NOT NULL,
	idEfectorDestino int DEFAULT 0 NOT NULL,
	otroEfectorDestino nvarchar(500) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idEspecialidad int NULL,
	CONSTRAINT PK_INT_Ingreso PRIMARY KEY (idIngreso),
	CONSTRAINT FK_INT_Ingreso_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente),
	CONSTRAINT FK__INT_Ingre__idNiv__41648637 FOREIGN KEY (idNivelInstruccion) REFERENCES SIntegralH.dbo.INT_NivelDeInstruccion(idNivelInstruccion),
	CONSTRAINT FK__INT_Ingre__idNiv__4258AA70 FOREIGN KEY (idNivelInstruccion) REFERENCES SIntegralH.dbo.INT_NivelDeInstruccion(idNivelInstruccion),
	CONSTRAINT FK__INT_Ingre__idSit__434CCEA9 FOREIGN KEY (idSituacionLaboral) REFERENCES SIntegralH.dbo.INT_SituacionLaboral(idSituacionLaboral),
	CONSTRAINT FK__INT_Ingre__idSit__4440F2E2 FOREIGN KEY (idSituacionLaboral) REFERENCES SIntegralH.dbo.INT_SituacionLaboral(idSituacionLaboral)
);


-- SIntegralH.dbo.INT_IngresoDiagnostico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_IngresoDiagnostico;

CREATE TABLE SIntegralH.dbo.INT_IngresoDiagnostico (
	idIngresoDiagnostico int IDENTITY(1,1) NOT NULL,
	idIngreso int NOT NULL,
	idEfector int NOT NULL,
	fecha datetime DEFAULT '01/01/1900' NOT NULL,
	hora varchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idDiagnostico int NOT NULL,
	principal bit DEFAULT 0 NOT NULL,
	idCausaExterna int DEFAULT 0 NOT NULL,
	idLugarCausaExterna int DEFAULT 0 NOT NULL,
	idDiagnosticoCausaExterna int NOT NULL,
	idDiagnosticoProlongaInternacion int DEFAULT 0 NOT NULL,
	fechaFinProlongaInternacion datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	idUsuarioRegistro int DEFAULT 0 NOT NULL,
	fechaRegistro datetime DEFAULT (1)/(1))/(1900 NOT NULL,
	CONSTRAINT PK_INT_IngresoDiagnostico PRIMARY KEY (idIngresoDiagnostico),
	CONSTRAINT FK_INT_IngresoDiagnostico_INT_Ingreso FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso)
);


-- SIntegralH.dbo.INT_IngresoProcedimientoQuirurjico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_IngresoProcedimientoQuirurjico;

CREATE TABLE SIntegralH.dbo.INT_IngresoProcedimientoQuirurjico (
	idIngresoProcedimientoQuirurjico int IDENTITY(1,1) NOT NULL,
	idIngreso int NOT NULL,
	idEfector int NOT NULL,
	idProcedimientoQuirurjico int NOT NULL,
	fecha datetime NOT NULL,
	hora varchar(5) COLLATE Modern_Spanish_CI_AS NOT NULL,
	observaciones nvarchar(2000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	CONSTRAINT PK_INT_IngresoProcedimientoQuirurjico PRIMARY KEY (idIngresoProcedimientoQuirurjico),
	CONSTRAINT FK_INT_IngresoProcedimientoQuirurjico_INT_Ingreso FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso)
);


-- SIntegralH.dbo.INT_MovimientoCama definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_MovimientoCama;

CREATE TABLE SIntegralH.dbo.INT_MovimientoCama (
	idMovimientoCama int IDENTITY(1,1) NOT NULL,
	idIngreso int NOT NULL,
	idEfector int NOT NULL,
	fechaDesde datetime NOT NULL,
	horaDesde varchar(5) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	fechaHasta datetime DEFAULT '01/01/1900' NOT NULL,
	idServicio int NOT NULL,
	idHabitacion int DEFAULT 0 NOT NULL,
	idCama int NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	ingreso bit DEFAULT 0 NOT NULL,
	idEspecialidad int NULL,
	idTipoMovimiento int NULL,
	idServicioAnterior int NULL,
	idMovimientoAnterior int NULL,
	CONSTRAINT PK_INT_Pase PRIMARY KEY (idMovimientoCama),
	CONSTRAINT FK_INT_MovimientoCama_INT_Cama FOREIGN KEY (idCama) REFERENCES SIntegralH.dbo.INT_Cama(idCama),
	CONSTRAINT FK_INT_MovimientoCama_INT_Ingreso FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso),
	CONSTRAINT FK_INT_MovimientoCama_INT_Servicio FOREIGN KEY (idServicio) REFERENCES SIntegralH.dbo.INT_Servicio(idServicio)
);


-- SIntegralH.dbo.LAB_Protocolo definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.LAB_Protocolo;

CREATE TABLE SIntegralH.dbo.LAB_Protocolo (
	idProtocolo int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	numero int NOT NULL,
	numeroTipoServicio int DEFAULT 0 NOT NULL,
	numeroDiario int NOT NULL,
	prefijoSector varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	numeroSector int DEFAULT 0 NOT NULL,
	idSector int DEFAULT 0 NOT NULL,
	sala varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	cama varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idTipoServicio int NOT NULL,
	fecha datetime NOT NULL,
	fechaOrden datetime NOT NULL,
	fechaRetiro datetime NOT NULL,
	idPaciente int NOT NULL,
	idEfectorSolicitante int NOT NULL,
	idEspecialistaSolicitante int NOT NULL,
	idObraSocial int NOT NULL,
	idOrigen int NOT NULL,
	idPrioridad int NOT NULL,
	observacion nvarchar(4000) COLLATE Modern_Spanish_CI_AS NOT NULL,
	alerta bit NOT NULL,
	edad int DEFAULT 0 NOT NULL,
	unidadEdad int DEFAULT 0 NOT NULL,
	sexo nvarchar(1) COLLATE Modern_Spanish_CI_AS DEFAULT N'I' NOT NULL,
	embarazada nvarchar(1) COLLATE Modern_Spanish_CI_AS DEFAULT N'N' NOT NULL,
	estado int DEFAULT 0 NOT NULL,
	impreso bit DEFAULT 0 NOT NULL,
	baja bit DEFAULT 0 NOT NULL,
	idUsuarioRegistro int NOT NULL,
	fechaRegistro datetime NOT NULL,
	observacionesResultados nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	idMuestra int DEFAULT '0' NOT NULL,
	numeroOrigen varchar(50) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	fechaTomaMuestra datetime NULL,
	CONSTRAINT PK_LAB_Protocolo PRIMARY KEY (idProtocolo),
	CONSTRAINT FK_LAB_Protocolo_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);
 CREATE NONCLUSTERED INDEX IX_LAB_Protocolo ON SIntegralH.dbo.LAB_Protocolo (  idProtocolo ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX idx_idefector ON SIntegralH.dbo.LAB_Protocolo (  baja ASC  )  
	 INCLUDE ( cama , edad , fecha , idEfector , idEfectorSolicitante , idMuestra , idOrigen , idPaciente , idPrioridad , idProtocolo , idSector , sala , sexo , unidadEdad ) 
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- SIntegralH.dbo.Sys_AntecedenteEnfermedad definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_AntecedenteEnfermedad;

CREATE TABLE SIntegralH.dbo.Sys_AntecedenteEnfermedad (
	idAntecedenteEnfermedad int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idPaciente int NOT NULL,
	FechaRegistro datetime NOT NULL,
	Familiar bit NULL,
	TipoParentezco varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CODCIE10 int NOT NULL,
	CONSTRAINT PK_Sys_AntecedenteEnfermedad PRIMARY KEY (idAntecedenteEnfermedad),
	CONSTRAINT FK_Sys_AntecedenteEnfermedad_Sys_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.Sys_HistoriaClinica definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.Sys_HistoriaClinica;

CREATE TABLE SIntegralH.dbo.Sys_HistoriaClinica (
	idHistoriaClinica int IDENTITY(1,1) NOT NULL,
	idPaciente int NULL,
	idEstadoHistoriaClinica int NULL,
	fechaAlta datetime NULL,
	numero int NULL,
	CONSTRAINT PK_HistoriaClinica PRIMARY KEY (idHistoriaClinica),
	CONSTRAINT FK_HistoriaClinica_Paciente FOREIGN KEY (idPaciente) REFERENCES SIntegralH.dbo.Sys_Paciente(idPaciente)
);


-- SIntegralH.dbo.VGI_Datos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.VGI_Datos;

CREATE TABLE SIntegralH.dbo.VGI_Datos (
	idVGIDato int IDENTITY(1,1) NOT NULL,
	idPaciente int NULL,
	idTurno int NULL,
	Fecha datetime NULL,
	Vivienda nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	AñosEscolaridad numeric(18,0) NULL,
	TrabajoPrevio nvarchar(150) COLLATE Modern_Spanish_CI_AS NULL,
	Ingresos nvarchar(15) COLLATE Modern_Spanish_CI_AS NULL,
	CentroAsistencia int NULL,
	FamiliarACargo nvarchar(150) COLLATE Modern_Spanish_CI_AS NULL,
	Vinculo nvarchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	idMedicoCabecera int NULL,
	Contacto nvarchar(150) COLLATE Modern_Spanish_CI_AS NULL,
	TotalClinico int NULL,
	TotalRCVG int NULL,
	TotalABVD int NULL,
	TotalAIVD int NULL,
	TotalSocial int NULL,
	TotalMental int NULL,
	ProximaEvaluacion datetime NULL,
	idUsuarioCarga int NULL,
	FechaCarga datetime NULL,
	VisionAlteracion varchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	AudicionAlteracion varchar(2) COLLATE Modern_Spanish_CI_AS NULL,
	Medicacion nvarchar(150) COLLATE Modern_Spanish_CI_AS NULL,
	CONSTRAINT PK_VGI_Datos PRIMARY KEY (idVGIDato),
	CONSTRAINT FK_VGI_Datos_CON_Turno FOREIGN KEY (idTurno) REFERENCES SIntegralH.dbo.CON_Turno(idTurno),
	CONSTRAINT FK_VGI_Datos_Sys_Profesional FOREIGN KEY (idMedicoCabecera) REFERENCES SIntegralH.dbo.Sys_Profesional(idProfesional)
);


-- SIntegralH.dbo.vgi_ItemsDatos definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.vgi_ItemsDatos;

CREATE TABLE SIntegralH.dbo.vgi_ItemsDatos (
	idVGItemDatos int NOT NULL,
	idVGIDatos int NULL,
	idItems int NULL,
	Valor int NULL,
	CONSTRAINT PK_vgi_ItemsDatos PRIMARY KEY (idVGItemDatos),
	CONSTRAINT FK_vgi_ItemsDatos_VGI_Datos FOREIGN KEY (idVGIDatos) REFERENCES SIntegralH.dbo.VGI_Datos(idVGIDato),
	CONSTRAINT FK_vgi_ItemsDatos_vgi_Items FOREIGN KEY (idItems) REFERENCES SIntegralH.dbo.vgi_Items(idItems)
);


-- SIntegralH.dbo.APR_HistoriaClinicaPerinatalDetalle definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.APR_HistoriaClinicaPerinatalDetalle;

CREATE TABLE SIntegralH.dbo.APR_HistoriaClinicaPerinatalDetalle (
	idHistoriaClinicaPerinatalDetalle int IDENTITY(1,1) NOT NULL,
	idEfector int NOT NULL,
	idHistoriaClinicaPerinatal int NOT NULL,
	idConsulta int NULL,
	Fecha datetime NULL,
	EdadGestacional decimal(5,2) NULL,
	Peso decimal(6,3) NULL,
	IMC decimal(5,2) NULL,
	PA varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	AlturaUterina decimal(5,2) NULL,
	Presentacion varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	FCF int NULL,
	MovimientosFetales varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	Proteinuria varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	AlarmaExamenesTratamientos varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	Observaciones varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	InicialesTecnico varchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	ProximaCita datetime NULL,
	CreatedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	CreatedOn datetime NULL,
	ModifiedBy varchar(50) COLLATE Modern_Spanish_CI_AS NULL,
	ModifiedOn datetime NULL,
	activa bit DEFAULT 1 NOT NULL,
	CONSTRAINT PK_APR_HistoriaClinicaPerinatalDetalle PRIMARY KEY (idHistoriaClinicaPerinatalDetalle),
	CONSTRAINT FK_APR_HistoriaClinicaPerinatalDetalle_CON_Consulta FOREIGN KEY (idConsulta) REFERENCES SIntegralH.dbo.CON_Consulta(idConsulta)
);


-- SIntegralH.dbo.INT_AuditoriaIngreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_AuditoriaIngreso;

CREATE TABLE SIntegralH.dbo.INT_AuditoriaIngreso (
	idAuditoriaIngreso int IDENTITY(1,1) NOT NULL,
	idIngreso int NOT NULL,
	fecha datetime NOT NULL,
	hora nvarchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	accion nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	username nvarchar(50) COLLATE Modern_Spanish_CI_AS NOT NULL,
	valor nvarchar(4000) COLLATE Modern_Spanish_CI_AS DEFAULT '' NOT NULL,
	CONSTRAINT PK_INT_AuditoriaIngreso PRIMARY KEY (idAuditoriaIngreso),
	CONSTRAINT FK_INT_AuditoriaIngreso_INT_Ingreso FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso)
);


-- SIntegralH.dbo.INT_DatosEgreso definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_DatosEgreso;

CREATE TABLE SIntegralH.dbo.INT_DatosEgreso (
	idDatosEgreso int IDENTITY(1,1) NOT NULL,
	tratamientoFarmacologico nvarchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	tratamientoNoFarmacologico nvarchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	situacionPendiente nvarchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	observacionesEgreso nvarchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	sintesisEgreso nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	intercurrencias nvarchar(MAX) COLLATE Modern_Spanish_CI_AS NULL,
	estadoAlAlta nvarchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	pronosticoAlAlta nvarchar(300) COLLATE Modern_Spanish_CI_AS NULL,
	idIngreso int NULL,
	CONSTRAINT PK__INT_Dato__E8570F366B8FCA2D PRIMARY KEY (idDatosEgreso),
	CONSTRAINT FK__INT_Datos__idIng__38CF4036 FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso),
	CONSTRAINT FK__INT_Datos__idIng__39C3646F FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso)
);


-- SIntegralH.dbo.INT_EventoObstetrico definition

-- Drop table

-- DROP TABLE SIntegralH.dbo.INT_EventoObstetrico;

CREATE TABLE SIntegralH.dbo.INT_EventoObstetrico (
	idEventoObstetrico int IDENTITY(1,1) NOT NULL,
	idIngreso int NULL,
	fechaTerminacionEmbarazo datetime NOT NULL,
	edadGestacional varchar(40) COLLATE Modern_Spanish_CI_AS NOT NULL,
	paridad varchar(40) COLLATE Modern_Spanish_CI_AS NOT NULL,
	tipoDeParto nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	pesoAlNacer nvarchar(10) COLLATE Modern_Spanish_CI_AS NULL,
	condicionAlNacer nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	terminacion nvarchar(20) COLLATE Modern_Spanish_CI_AS NULL,
	idSexo int NULL,
	CONSTRAINT PK__INT_Even__67B7962B6F605B11 PRIMARY KEY (idEventoObstetrico),
	CONSTRAINT FK__INT_Event__idIng__3AB788A8 FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso),
	CONSTRAINT FK__INT_Event__idIng__3BABACE1 FOREIGN KEY (idIngreso) REFERENCES SIntegralH.dbo.INT_Ingreso(idIngreso),
	CONSTRAINT FK__INT_Event__idSex__3C9FD11A FOREIGN KEY (idSexo) REFERENCES SIntegralH.dbo.Sys_Sexo(idSexo),
	CONSTRAINT FK__INT_Event__idSex__3D93F553 FOREIGN KEY (idSexo) REFERENCES SIntegralH.dbo.Sys_Sexo(idSexo)
);


-- dbo.CON_CantidadSobreTurnos source

ALTER VIEW [dbo].[CON_CantidadSobreTurnos]
AS
SELECT     COUNT(*) AS Cantidad, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurnoEstado < 4) AND  sobreturno=1
and idTurnoAcompaniante=0
GROUP BY idAgenda;


-- dbo.CON_CantidadTipoTurnosEspecialidad source

ALTER VIEW [dbo].[CON_CantidadTipoTurnosEspecialidad]
AS
SELECT     COUNT(*) AS Cantidad, idTipoTurno, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurnoEstado < 4)
and idTurnoAcompaniante=0
GROUP BY idTipoTurno, idAgenda;


-- dbo.CON_CantidadTurnosAusentes source

ALTER VIEW [dbo].[CON_CantidadTurnosAusentes]
AS
SELECT     COUNT(*) AS cantidad, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurno NOT IN
                          (SELECT     idTurno
                            FROM          dbo.CON_TurnoAsistencia)) AND (idTurnoEstado < 4)and idTurnoAcompaniante=0
GROUP BY idAgenda;


-- dbo.CON_CantidadTurnosBloqueados source

ALTER VIEW [dbo].[CON_CantidadTurnosBloqueados]
AS
SELECT     idAgenda, COUNT(DISTINCT horaTurno) AS CantidadBloqueado
FROM         dbo.CON_TurnoBloqueo
WHERE     (fechaDesBloqueo = '19000101')
GROUP BY idAgenda;


-- dbo.CON_CantidadTurnosCodificados source

ALTER view [dbo].[CON_CantidadTurnosCodificados] as
select count(*) as cantidad, C.idturno
from  CON_consulta as C
inner join Con_consultaDiagnostico as CD on C.idConsulta=Cd.idConsulta
inner join CON_Turno as T on C.idTurno=T.idTurno
where Cd.principal=1 and C.idturno>0
and idTurnoAcompaniante=0
group by C.idturno;


-- dbo.CON_CantidadTurnosDados source

ALTER VIEW [dbo].[CON_CantidadTurnosDados]
AS
SELECT     COUNT(*) AS Cantidad, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurnoEstado < 4)
and idTurnoAcompaniante=0
GROUP BY idAgenda;


-- dbo.CON_CantidadTurnosDadosAnticipados source

ALTER VIEW [dbo].[CON_CantidadTurnosDadosAnticipados]
AS
SELECT     COUNT(*) AS Cantidad, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurnoEstado < 4) AND (idTipoTurno = 1)
and idTurnoAcompaniante=0
GROUP BY idAgenda;


-- dbo.CON_CantidadTurnosDadosDia source

ALTER VIEW [dbo].[CON_CantidadTurnosDadosDia]
AS
SELECT     COUNT(*) AS Cantidad, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurnoEstado < 4) AND (idTipoTurno = 0) and idTurnoAcompaniante=0
GROUP BY idAgenda;


-- dbo.CON_CantidadTurnosEspecialidad source

ALTER VIEW [dbo].[CON_CantidadTurnosEspecialidad]
AS
SELECT     A.idAgenda, EE.porcentajeTurnosDia, EE.porcentajeTurnosAnticipado, A.horaInicio, A.horaFin, A.duracion, CASE WHEN DATEDIFF(minute, horaInicio, horaFin) 
                      % duracion > 0 THEN (DATEDIFF(minute, horaInicio, horaFin) / duracion) + 1 ELSE (DATEDIFF(minute, horaInicio, horaFin) / duracion) END AS cantidadTurnos
FROM         dbo.Sys_RelEspecialidadEfector AS EE INNER JOIN
                      dbo.CON_Agenda AS A ON EE.idEspecialidad = A.idEspecialidad AND EE.idEfector = A.idEfector;


-- dbo.CON_CantidadTurnosGenerados source

ALTER VIEW [dbo].[CON_CantidadTurnosGenerados]
AS
select distinct idAgenda,case when DATEDIFF(minute, horaInicio, horaFin)% duracion>0 
then  (DATEDIFF(minute, horaInicio, horaFin)/ duracion) +1 else (DATEDIFF(minute, horaInicio, horaFin)/ duracion) end AS cantidad

from Con_agenda;


-- dbo.CON_CantidadTurnosPresentes source

ALTER VIEW [dbo].[CON_CantidadTurnosPresentes]
AS
SELECT     COUNT(*) AS cantidad, idAgenda
FROM         dbo.CON_Turno
WHERE     (idTurno IN
                          (SELECT DISTINCT idTurno
                            FROM          dbo.CON_TurnoAsistencia)) AND (idTurnoEstado < 4)
                            and idTurnoAcompaniante=0
GROUP BY idAgenda;


-- dbo.CON_CantidadTurnosPrestacion source

ALTER view [dbo].[CON_CantidadTurnosPrestacion] as
SELECT     A.idAgenda, A.horaInicio, A.horaFin, A.duracion, DATEDIFF(minute, A.horaInicio, A.horaFin) / A.duracion AS cantidadTurnos, A.idTipoPrestacion
FROM         CON_Agenda AS A INNER JOIN
                      CON_TipoPrestacion AS TP ON A.idTipoPrestacion = TP.idTipoPrestacion
WHERE     (A.idTipoPrestacion > 0);


-- dbo.CON_DiagPrincipalTurnos source

ALTER VIEW [dbo].[CON_DiagPrincipalTurnos]
AS
SELECT DISTINCT C.idTurno, dbo.Sys_CIE10.Nombre, CD.principal
FROM         dbo.CON_Consulta AS C INNER JOIN
                      dbo.CON_ConsultaDiagnostico AS CD ON C.idConsulta = CD.idConsulta INNER JOIN
                      dbo.Sys_CIE10 ON CD.CODCIE10 = dbo.Sys_CIE10.ID
WHERE     (CD.principal = 1) AND (C.idTurno > 0);


-- dbo.CON_SobreTurnos source

ALTER VIEW [dbo].[CON_SobreTurnos]
AS
SELECT     dbo.Sys_Efector.nombre, COUNT(*) AS cantidadTurnos
FROM         dbo.CON_Turno INNER JOIN
                      dbo.CON_Agenda ON dbo.CON_Agenda.idAgenda = dbo.CON_Turno.idAgenda INNER JOIN
                      dbo.Sys_Efector ON dbo.Sys_Efector.idEfector = dbo.CON_Agenda.idEfector
WHERE     (dbo.CON_Turno.fecha >= '20130101') AND (dbo.CON_Turno.fecha <= '20130430') AND (dbo.CON_Turno.idTurnoEstado < 4) AND (dbo.CON_Turno.sobreturno=1)
and idTurnoAcompaniante=0
GROUP BY dbo.Sys_Efector.nombre;


-- dbo.CON_TurnoGrupoEtareoC2 source

ALTER VIEW [dbo].[CON_TurnoGrupoEtareoC2]
AS
SELECT DISTINCT 
                      T.idTurno, CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) < 1 THEN COUNT(*) END AS [<1], 
                      CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) = 1 THEN COUNT(*) END AS [1], CASE WHEN FLOOR(CAST(DATEDIFF(day, 
                      B.fechaNacimiento, T .fecha) AS float) / 365) >= 2 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 4 THEN COUNT(*) END AS [2 a 4], 
                      CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 5 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) 
                      / 365) <= 9 THEN COUNT(*) END AS [5 a 9], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 10 AND 
                      FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 14 THEN COUNT(*) END AS [10 a 14], CASE WHEN FLOOR(CAST(DATEDIFF(day, 
                      B.fechaNacimiento, T .fecha) AS float) / 365) >= 15 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 24 THEN COUNT(*) 
                      END AS [15 a 24], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 25 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, 
                      T .fecha) AS float) / 365) <= 34 THEN COUNT(*) END AS [25 a 34], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 35 AND 
                      FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 44 THEN COUNT(*) END AS [35 a 44], CASE WHEN FLOOR(CAST(DATEDIFF(day, 
                      B.fechaNacimiento, T .fecha) AS float) / 365) >= 45 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 64 THEN COUNT(*) 
                      END AS [45 a 64], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 65 THEN COUNT(*) END AS [65 y +], 
                      CASE WHEN B.idSexo = 3 THEN COUNT(*) END AS M, CASE WHEN B.idSexo = 2 THEN COUNT(*) END AS F, CASE WHEN B.idSexo = 1 THEN COUNT(*) END AS I, 
                      T.idAgenda
FROM         dbo.CON_Turno AS T INNER JOIN
                      dbo.Sys_Paciente AS B ON T.idPaciente = B.idPaciente
WHERE     (T.idTurnoEstado < 4) and idTurnoAcompaniante=0
GROUP BY T.idTurno, B.fechaNacimiento, T.fecha, B.idSexo, T.idAgenda;


-- dbo.CON_TurnosAnticipadosAusentes source

ALTER VIEW [dbo].[CON_TurnosAnticipadosAusentes]
AS
SELECT     dbo.Sys_Efector.nombre, COUNT(*) AS cantidadTurnos, dbo.CON_Agenda.idAgenda
FROM         dbo.CON_Turno INNER JOIN
                      dbo.CON_Agenda ON dbo.CON_Agenda.idAgenda = dbo.CON_Turno.idAgenda INNER JOIN
                      dbo.Sys_Efector ON dbo.Sys_Efector.idEfector = dbo.CON_Agenda.idEfector
WHERE     (dbo.CON_Turno.idTurnoEstado < 4) AND (dbo.CON_Turno.idTipoTurno = 1)and Con_turno.sobreturno=0 AND 
                      (dbo.CON_Turno.idTurno NOT IN
                          (SELECT DISTINCT idTurno
                            FROM          dbo.CON_TurnoAsistencia)) and idTurnoAcompaniante=0
GROUP BY dbo.Sys_Efector.nombre,dbo.CON_Agenda.idAgenda;


-- dbo.CON_TurnosCantidadDemandaRechazada source

ALTER VIEW [dbo].[CON_TurnosCantidadDemandaRechazada]
AS
SELECT     idEfector, COUNT(*) AS cantidadDemanda, fechaRegistro
FROM         dbo.CON_DemandaRechazada
WHERE     (idTurnoResolucion = 0) AND (idEspecialidad = 14)
GROUP BY idEfector, fechaRegistro;


-- dbo.CON_TurnosDelDiaConAsistencia source

ALTER VIEW [dbo].[CON_TurnosDelDiaConAsistencia]
AS
SELECT     dbo.Sys_Efector.nombre, COUNT(*) AS cantidadTurnos,dbo.CON_Agenda.idAgenda
FROM         dbo.CON_Turno INNER JOIN
                      dbo.CON_Agenda ON dbo.CON_Agenda.idAgenda = dbo.CON_Turno.idAgenda INNER JOIN
                      dbo.Sys_Efector ON dbo.Sys_Efector.idEfector = dbo.CON_Agenda.idEfector
WHERE     (dbo.CON_Turno.idTurnoEstado < 4) AND (dbo.CON_Turno.idTipoTurno = 0) AND 
                      (dbo.CON_Turno.sobreturno = 0) AND (dbo.CON_Turno.idTurno IN
                          (SELECT DISTINCT idTurno
                            FROM          dbo.CON_TurnoAsistencia)) AND (dbo.CON_Agenda.idAgendaEstado = 4)
                            and idTurnoAcompaniante=0
GROUP BY dbo.Sys_Efector.nombre,dbo.CON_Agenda.idAgenda;


-- dbo.CON_TurnosDelDiaSinAsistencia source

ALTER VIEW [dbo].[CON_TurnosDelDiaSinAsistencia]
AS
SELECT     dbo.Sys_Efector.nombre, COUNT(*) AS cantidadTurnos, dbo.CON_Agenda.idAgenda
FROM         dbo.CON_Turno INNER JOIN
                      dbo.CON_Agenda ON dbo.CON_Agenda.idAgenda = dbo.CON_Turno.idAgenda INNER JOIN
                      dbo.Sys_Efector ON dbo.Sys_Efector.idEfector = dbo.CON_Agenda.idEfector
WHERE     (dbo.CON_Turno.idTurnoEstado < 4) AND (dbo.CON_Turno.idTipoTurno = 0)and Con_turno.sobreturno=0 AND 
                      (dbo.CON_Turno.idTurno NOT IN
                          (SELECT DISTINCT idTurno
                            FROM          dbo.CON_TurnoAsistencia)) and idTurnoAcompaniante=0
GROUP BY dbo.Sys_Efector.nombre,dbo.CON_Agenda.idAgenda;


-- dbo.CON_TurnosProgramadosConAsistencia source

ALTER VIEW [dbo].[CON_TurnosProgramadosConAsistencia]
AS
SELECT     dbo.Sys_Efector.nombre, COUNT(*) AS cantidadTurnos, dbo.CON_Agenda.idAgenda
FROM         dbo.CON_Turno INNER JOIN
                      dbo.CON_Agenda ON dbo.CON_Agenda.idAgenda = dbo.CON_Turno.idAgenda INNER JOIN
                      dbo.Sys_Efector ON dbo.Sys_Efector.idEfector = dbo.CON_Agenda.idEfector
WHERE     (dbo.CON_Turno.idTurnoEstado < 4) AND (dbo.CON_Turno.idTipoTurno = 1) AND 
                      (dbo.CON_Turno.sobreturno = 0) AND (dbo.CON_Turno.idTurno IN
                          (SELECT DISTINCT idTurno
                            FROM          dbo.CON_TurnoAsistencia)) AND (dbo.CON_Agenda.idAgendaEstado = 4)
                            and idTurnoAcompaniante=0
GROUP BY dbo.Sys_Efector.nombre,dbo.CON_Agenda.idAgenda;


-- dbo.CON_TurnosProgramadosSinAsistencia source

ALTER VIEW [dbo].[CON_TurnosProgramadosSinAsistencia]
AS
SELECT     dbo.Sys_Efector.nombre, COUNT(*) AS cantidadTurnos
FROM         dbo.CON_Turno INNER JOIN
                      dbo.CON_Agenda ON dbo.CON_Agenda.idAgenda = dbo.CON_Turno.idAgenda INNER JOIN
                      dbo.Sys_Efector ON dbo.Sys_Efector.idEfector = dbo.CON_Agenda.idEfector
WHERE     (dbo.CON_Turno.fecha >= '20130101') AND (dbo.CON_Turno.fecha <= '20130430') AND (dbo.CON_Turno.idTurnoEstado < 4) AND (dbo.CON_Turno.idTipoTurno = 1) AND 
                      (dbo.CON_Turno.sobreturno = 0) AND (dbo.CON_Turno.idTurno NOT IN
                          (SELECT DISTINCT idTurno
                            FROM          dbo.CON_TurnoAsistencia)) AND (dbo.CON_Agenda.idAgendaEstado = 4)
                            and idTurnoAcompaniante=0
GROUP BY dbo.Sys_Efector.nombre;


-- dbo.CON_VistaAgendas source

ALTER VIEW [dbo].[CON_VistaAgendas]
AS
SELECT     idAgenda, idAgendaEstado, idConsultorio, fecha, DATEADD(minute, CONVERT(int, SUBSTRING(horaInicio, 4, 4)), DATEADD(hour, CONVERT(int, 
                      SUBSTRING(horaInicio, 1, 2)), fecha)) AS HoraInicio, DATEADD(minute, CONVERT(int, SUBSTRING(horaFin, 4, 4)), DATEADD(hour, CONVERT(int, 
                      SUBSTRING(horaFin, 1, 2)), fecha)) AS HoraFin, idEfector
FROM         dbo.CON_Agenda;


-- dbo.CON_VwConsultas source

ALTER VIEW [dbo].[CON_VwConsultas]
AS
SELECT     E.idEfector, E.nombre AS Efector, ES.nombre AS Especialidad, PF.NombreCompleto AS Profesional, PF.idTipoProfesional, TP.nombre AS TipoProfesional, 
                      CD.CODCIE10, dbo.Sys_CIE10.CODIGO, dbo.Sys_CIE10.Nombre AS Diagnostico, C.idConsulta, C.fecha, C.hora, C.idPaciente, C.idEspecialidad, C.idProfesional, 
                      C.informeConsulta, C.idUsuarioRegistro, C.fechaRegistro, P.numeroDocumento, P.apellido, P.nombre, P.fechaNacimiento
FROM         dbo.Sys_TipoProfesional AS TP RIGHT OUTER JOIN
                      dbo.Sys_Profesional AS PF ON TP.idTipoProfesional = PF.idTipoProfesional RIGHT OUTER JOIN
                      dbo.Sys_Paciente AS P INNER JOIN
                      dbo.CON_Consulta AS C INNER JOIN
                      dbo.Sys_Efector AS E ON C.idEfector = E.idEfector INNER JOIN
                      dbo.Sys_Especialidad AS ES ON C.idEspecialidad = ES.idEspecialidad ON P.idPaciente = C.idPaciente LEFT OUTER JOIN
                      dbo.Sys_CIE10 INNER JOIN
                      dbo.CON_ConsultaDiagnostico AS CD ON dbo.Sys_CIE10.ID = CD.CODCIE10 ON C.idConsulta = CD.idConsulta ON PF.idProfesional = C.idProfesional
WHERE     (CD.CODCIE10 <> 9449) AND (E.idEfector <> 222) OR
                      (CD.CODCIE10 <> 9620);


-- dbo.Con_TurnoGrupoEtareo source

ALTER VIEW [dbo].[Con_TurnoGrupoEtareo]
AS
SELECT DISTINCT 
                      T.idTurno, CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) < 1 THEN COUNT(*) END AS [<1], 
                      CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) = 1 THEN COUNT(*) END AS [1], CASE WHEN FLOOR(CAST(DATEDIFF(day, 
                      B.fechaNacimiento, T .fecha) AS float) / 365) >= 2 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 5 THEN COUNT(*) END AS [2 a 5], 
                      CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 6 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) 
                      / 365) <= 9 THEN COUNT(*) END AS [6 a 9], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 10 AND 
                      FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 14 THEN COUNT(*) END AS [10 a 14], CASE WHEN FLOOR(CAST(DATEDIFF(day, 
                      B.fechaNacimiento, T .fecha) AS float) / 365) >= 15 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 19 THEN COUNT(*) 
                      END AS [15 a 19], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 20 AND FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, 
                      T .fecha) AS float) / 365) <= 39 THEN COUNT(*) END AS [20 a 39], CASE WHEN FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) >= 40 AND 
                      FLOOR(CAST(DATEDIFF(day, B.fechaNacimiento, T .fecha) AS float) / 365) <= 69 THEN COUNT(*) END AS [40 a 69], CASE WHEN FLOOR(CAST(DATEDIFF(day, 
                      B.fechaNacimiento, T .fecha) AS float) / 365) >= 70 THEN COUNT(*) END AS [70 y +], CASE WHEN B.idSexo = 3 THEN COUNT(*) END AS M, 
                      CASE WHEN B.idSexo = 2 THEN COUNT(*) END AS F, CASE WHEN B.idSexo = 1 THEN COUNT(*) END AS I, T.idAgenda
FROM         dbo.CON_Turno AS T INNER JOIN
                      dbo.Sys_Paciente AS B ON T.idPaciente = B.idPaciente
WHERE     (T.idTurnoEstado < 4)
GROUP BY T.idTurno, B.fechaNacimiento, T.fecha, B.idSexo, T.idAgenda;


-- dbo.GUARDIA_GrupoEtareoC2 source

ALTER VIEW [dbo].[GUARDIA_GrupoEtareoC2]
AS
SELECT     CONVERT(VARCHAR(10), RG.ingreso_fechaHora, 112) AS fechaIngreso, SysCie10.ID, CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, 
                      RG.ingreso_fechaHora) AS FLOAT) / 365) < 1 THEN COUNT(*) END AS [<1], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) 
                      AS FLOAT) / 365) = 1 THEN COUNT(*) END AS [1], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) >= 2 AND 
                      FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) <= 4 THEN COUNT(*) END AS [2 a 4], 
                      CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) >= 5 AND FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, 
                      RG.ingreso_fechaHora) AS FLOAT) / 365) <= 9 THEN COUNT(*) END AS [5 a 9], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) 
                      AS FLOAT) / 365) >= 10 AND FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) <= 14 THEN COUNT(*) END AS [10 a 14], 
                      CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) >= 15 AND FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, 
                      RG.ingreso_fechaHora) AS FLOAT) / 365) <= 24 THEN COUNT(*) END AS [15 a 24], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, 
                      RG.ingreso_fechaHora) AS FLOAT) / 365) >= 25 AND FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) <= 34 THEN COUNT(*) 
                      END AS [25 a 34], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) >= 35 AND FLOOR(CAST(DATEDIFF(DAY, 
                      B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) <= 44 THEN COUNT(*) END AS [35 a 44], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, 
                      RG.ingreso_fechaHora) AS FLOAT) / 365) >= 45 AND FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) <= 64 THEN COUNT(*) 
                      END AS [45 a 64], CASE WHEN FLOOR(CAST(DATEDIFF(DAY, B.fechaNacimiento, RG.ingreso_fechaHora) AS FLOAT) / 365) >= 65 THEN COUNT(*) END AS [65 y +], 
                      CASE WHEN B.idSexo = 3 THEN COUNT(*) END AS M, CASE WHEN B.idSexo = 2 THEN COUNT(*) END AS F, CASE WHEN B.idSexo = 1 THEN COUNT(*) END AS I
FROM         dbo.Guardia_Registros_Diagnosticos_Cie10 AS RGCIE10 INNER JOIN
                      dbo.Guardia_Registros AS RG ON RG.id = RGCIE10.idRegistroGuardia INNER JOIN
                      dbo.Sys_Paciente AS B ON RG.historia = B.idPaciente INNER JOIN
                      dbo.Sys_CIE10 AS SysCie10 ON RGCIE10.idCie10 = SysCie10.ID
WHERE     (SysCie10.C2 = 1) AND (RGCIE10.primeraVez = 1)
GROUP BY RGCIE10.fecha, SysCie10.ID, RG.ingreso_fechaHora, B.fechaNacimiento, B.idSexo;


-- dbo.Guardia_Ultimo_Triage source

ALTER VIEW [dbo].[Guardia_Ultimo_Triage]
AS
SELECT     TOP (100) PERCENT t2.id, t2.idClasificacion, t1.registroGuardia, MAX(t1.fechaHora) AS fechaHora
FROM         dbo.Guardia_Triage AS t1 INNER JOIN
                      dbo.Guardia_Triage AS t2 ON t2.id =
                          (SELECT     TOP (1) id
                            FROM          dbo.Guardia_Triage
                            WHERE      (registroGuardia = t1.registroGuardia)
                            ORDER BY id DESC)
WHERE     (t1.triage = 1)
GROUP BY t1.registroGuardia, t2.idClasificacion, t2.id
ORDER BY t1.registroGuardia;


-- dbo.INT_CamasBloqueadas source

ALTER VIEW [dbo].[INT_CamasBloqueadas]
AS
SELECT     S.idServicio, CASE WHEN COUNT(*) IS NULL THEN 0 ELSE COUNT(*) END AS [Camas Bloqueadas]
FROM         dbo.INT_BloqueoCama AS BC INNER JOIN
                      dbo.INT_Cama AS C ON BC.idCama = C.idCama INNER JOIN
                      dbo.INT_Servicio AS S ON C.idServicioInternacion = S.idServicio
WHERE C.baja=0 and     (BC.fechaHasta = '01/01/1900')
GROUP BY S.idServicio;


-- dbo.INT_CamasLibresConOxigeno source

--DROP VIEW [dbo].[INT_CamasConOxigeno]
ALTER VIEW dbo.INT_CamasLibresConOxigeno
as


SELECT C.idServicioInternacion as IdServicio , CASE WHEN COUNT(*) IS NULL THEN 0 ELSE COUNT(*) END AS [Cantidad]
FROM   dbo.INT_Cama AS C 
WHERE (C.baja = 0)  and C.idTipoCama=2 
--- valida que no esté ocupada
and C.idCama not in (
SELECT P.idcama
FROM  dbo.INT_MovimientoCama AS P INNER JOIN
               dbo.INT_Ingreso AS I ON P.idMovimientoCama = I.idMovimientoActual             
WHERE  (I.idMotivoEgreso = 0) AND (I.baja = 0))
--- valida que no esté bloqueada
and C.idCama not in 
(
select C.idCama
FROM         dbo.INT_BloqueoCama AS BC INNER JOIN
                      dbo.INT_Cama AS C ON BC.idCama = C.idCama INNER JOIN
                      dbo.INT_Servicio AS S ON C.idServicioInternacion = S.idServicio
WHERE C.baja=0 and (BC.fechaHasta = '01/01/1900'))
---
GROUP BY C.idServicioInternacion;


-- dbo.INT_CamasOcupadas source

ALTER VIEW [dbo].[INT_CamasOcupadas]
AS
SELECT S.idServicio, S.nombre, CASE WHEN COUNT(*) IS NULL THEN 0 ELSE COUNT(*) END AS [Camas Ocupadas]
FROM  dbo.INT_MovimientoCama AS P INNER JOIN
               dbo.INT_Ingreso AS I ON P.idMovimientoCama = I.idMovimientoActual INNER JOIN
               dbo.INT_Cama ON P.idCama = dbo.INT_Cama.idCama INNER JOIN
               dbo.INT_Servicio AS S ON dbo.INT_Cama.idServicioInternacion = S.idServicio
WHERE (dbo.INT_Cama.baja = 0) AND (I.idMotivoEgreso = 0) AND (I.baja = 0)
GROUP BY S.idServicio, S.nombre;


-- dbo.INT_CamasServicio source

ALTER VIEW [dbo].[INT_CamasServicio]
AS
SELECT S.idServicio, S.nombre AS Servicio, CASE WHEN COUNT(*) IS NULL THEN 0 ELSE COUNT(*) END AS [Cantidad Camas]
FROM  dbo.INT_Servicio AS S INNER JOIN
               dbo.INT_Cama AS C ON S.idServicio = C.idServicioInternacion
WHERE (C.baja = 0)
GROUP BY S.idServicio, S.nombre;


-- dbo.INT_OcupacionCama source

ALTER VIEW [dbo].[INT_OcupacionCama]
AS
SELECT        P.idCama, Pac.numeroDocumento, Pac.apellido, Pac.nombre, I.idIngreso, I.sexo, I.baja, ES.nombre AS especialidad, CONVERT(varchar(10), P.fechaDesde, 103) AS fechaIngreso, 
                         CASE WHEN P.fechahasta = '19000101' THEN datediff(dd, P.fechadesde, getdate()) ELSE datediff(dd, P.fechadesde, P.fechahasta) END AS diasEstada
FROM            dbo.INT_MovimientoCama AS P INNER JOIN
                         dbo.INT_Ingreso AS I ON P.idMovimientoCama = I.idMovimientoActual INNER JOIN
                         dbo.Sys_Paciente AS Pac ON I.idPaciente = Pac.idPaciente LEFT OUTER JOIN
                         dbo.INT_IngresoDiagnostico AS ID ON I.idIngreso = ID.idIngreso INNER JOIN
                         dbo.Sys_Especialidad AS ES ON ES.idEspecialidad = P.idEspecialidad
WHERE        (I.baja = 0) AND (I.idMotivoEgreso = 0) OR
                         (ID.idDiagnosticoProlongaInternacion > 0) AND (ID.fechaFinProlongaInternacion = '19000101');


-- dbo.INT_Pase source

ALTER VIEW [dbo].[INT_Pase]
AS
SELECT        dbo.INT_MovimientoCama.idMovimientoCama, dbo.INT_MovimientoCama.idIngreso, dbo.INT_MovimientoCama.idEfector, dbo.INT_MovimientoCama.fechaDesde, dbo.INT_MovimientoCama.idServicio, 
                         dbo.INT_MovimientoCama.idCama, dbo.INT_MovimientoCama.baja, dbo.INT_MovimientoCama.idUsuarioRegistro, dbo.INT_MovimientoCama.fechaRegistro, dbo.INT_Servicio.nombre, 
                         dbo.INT_MovimientoCama.fechaHasta, dbo.INT_MovimientoCama.idTipoMovimiento, dbo.INT_MovimientoCama.horaDesde
FROM            dbo.INT_MovimientoCama INNER JOIN
                         dbo.INT_Servicio ON dbo.INT_MovimientoCama.idServicio = dbo.INT_Servicio.idServicio;


-- dbo.INT_PrimerMovimientoCama source

ALTER view dbo.INT_PrimerMovimientoCama
as
select idIngreso, MIN (idmovimientocama) as idmovimientocama
from dbo.INT_MovimientoCama 

group by idIngreso;


-- dbo.LAB_Aislamiento source

ALTER VIEW [dbo].[LAB_Aislamiento]
AS
SELECT     G.nombre, PG.idProtocolo, PG.observaciones
FROM         dbo.LAB_ProtocoloGermen AS PG INNER JOIN
                      dbo.LAB_Germen AS G ON PG.idGermen = G.idGermen
WHERE     (PG.baja = 0);


-- dbo.LAB_ConteoAnalisis source

ALTER VIEW dbo.LAB_ConteoAnalisis
AS
SELECT DISTINCT TOP (100) PERCENT P.idProtocolo, DP.idItem AS idItem, P.idOrigen, P.fecha, P.idsector
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON P.idProtocolo = DP.idProtocolo
WHERE     (P.baja = 0) AND (DP.idUsuarioValida > 0);


-- dbo.LAB_TipoMuestraGrupoEtareo source

ALTER view [dbo].[LAB_TipoMuestraGrupoEtareo] as 
SELECT     TM.nombre as [Tipo Muestra],count(*) as cantidad,sum( vta_LAB_GruposEtareos.[<1]) as [<1], sum(vta_LAB_GruposEtareos.[1]) as [1],
sum(vta_LAB_GruposEtareos.[2 a 4]) as [2 a 4],sum( vta_LAB_GruposEtareos.[5 a 9]) as [5 a 9], 
                      sum(vta_LAB_GruposEtareos.[10 a 14]) as [10 a 14],sum( vta_LAB_GruposEtareos.[15 a 24]) as [15 a 24], 
sum(vta_LAB_GruposEtareos.[25 a 34]) as [25 a 34],sum( vta_LAB_GruposEtareos.[35 a 44]) as [35 a 44], 
                      sum(vta_LAB_GruposEtareos.[45 a 64]) as [45 a 64],
sum( vta_LAB_GruposEtareos.[65 y +]) as [65 y +],sum( vta_LAB_GruposEtareos.M) as M,sum( vta_LAB_GruposEtareos.F) as F,sum( vta_LAB_GruposEtareos.I) as I
FROM         LAB_Protocolo AS P INNER JOIN
                      LAB_Muestra AS TM ON P.idMuestra = TM.idMuestra INNER JOIN
                      vta_LAB_GruposEtareos ON P.idProtocolo = vta_LAB_GruposEtareos.idProtocolo

group by Tm.nombre;


-- dbo.LAB_extraccionesCentroSaud source

ALTER view LAB_extraccionesCentroSaud
as 
SELECT        S.nombre, X.anios, count(*) as cantidad
FROM            dbo.LAB_Protocolo AS P INNER JOIN
                         dbo.Sys_Efector AS S ON S.idEfector = P.idEfectorSolicitante
						  INNER JOIN  Sys_Paciente PP ON PP.idPaciente = P.idPaciente
						 CROSS APPLY ( select * from   [dbo].[udfDateDiffinYrMonDayTable](PP.fechaNacimiento, P.fecha) ) X
WHERE        (P.baja = 0) AND (P.fecha >= CONVERT(DATETIME, '2017-01-01 00:00:00', 102)) AND (P.fecha <= CONVERT(DATETIME, '2017-12-31 00:00:00', 102)) AND (S.nombre LIKE 'C.S%')
group by S.nombre, X.anios
-- order by S.nombre, X.anios;


-- dbo.LAB_fechaValidacionProtocolo source

ALTER view dbo.LAB_fechaValidacionProtocolo as
select 
distinct  
P.idProtocolo, 
DATEDIFF(dd,P.fechaRegistro,MAX(fechaValida)) as diasValidacion, MAX(fechaValida) as fechaValidacion


 from 
 LAB_Protocolo as P
 inner join LAB_DetalleProtocolo  as dP on dP.idProtocolo= P.idProtocolo
 
group by P.idProtocolo, P.fechaRegistro;


-- dbo.PECAS_CODIGOCIE10_por_Diag source

ALTER VIEW [dbo].[PECAS_CODIGOCIE10_por_Diag]
AS
SELECT     IDConsulta, [1] AS Diag1Codigo, [2] AS Diag2Codigo, [3] AS Diag3Codigo
FROM         (SELECT c.idConsulta,CI.CODIGO, ROW_NUMBER() OVER (PARTITION BY C.idConsulta
                       ORDER BY Cd.principal desC) AS Contador
FROM         [CON_Consulta] C LEFT JOIN
                      CON_ConsultaDiagnostico AS CD ON c.idConsulta = cd.idConsulta LEFT JOIN
                      Sys_CIE10 AS CI ON Cd.CODCIE10 = ci.id --LEFT JOIN
				--	Sys_CIE10Capitulo CC ON CC.idCie10Capitulo = CI.CAPITULO
					) main PIVOT (MAX(CODIGO) FOR Contador IN ([1], [2], [3])) AS CODIGOCIE10;


-- dbo.PECAS_CapituloCIE10_por_Diag source

ALTER VIEW [dbo].[PECAS_CapituloCIE10_por_Diag]
AS
SELECT     IDConsulta, [1] AS Diag1Capitulo, [2] AS Diag2Capitulo, [3] AS Diag3Capitulo
FROM         (SELECT c.idConsulta, CC.CAPITULO, ROW_NUMBER() OVER (PARTITION BY C.idConsulta
                       ORDER BY Cd.principal deSC) AS Contador
FROM         [CON_Consulta] C LEFT JOIN
                     CON_ConsultaDiagnostico AS CD ON c.idConsulta = cd.idConsulta LEFT JOIN
                      Sys_CIE10 AS CI ON Cd.CODCIE10 = ci.id LEFT JOIN
					  Sys_CIE10Capitulo CC ON CC.idCie10Capitulo = CI.CAPITULO
					  ) main PIVOT (MAX(CAPITULO) FOR Contador IN ([1], [2], [3])) AS CapituloCIE10;


-- dbo.PECAS_CausaExterna source

ALTER VIEW dbo.PECAS_CausaExterna
AS
SELECT        ID.idIngresoDiagnostico, ID.idIngreso, ID.fecha, ID.hora, ID.idDiagnostico, SC1.CODIGO, ID.principal, ID.idCausaExterna, ID.idLugarCausaExterna, ID.idDiagnosticoCausaExterna, SC.CODIGO AS Expr1, 
                         ID.idDiagnosticoProlongaInternacion, ID.fechaFinProlongaInternacion, ID.idUsuarioRegistro, ID.fechaRegistro
FROM            dbo.INT_IngresoDiagnostico AS ID LEFT OUTER JOIN
                         dbo.Sys_CIE10 AS SC ON ID.idDiagnosticoCausaExterna = SC.ID LEFT OUTER JOIN
                         dbo.Sys_CIE10 AS SC1 ON SC1.ID = ID.idDiagnostico
WHERE        (ID.idCausaExterna >= 1);


-- dbo.PECAS_DescriptorCIE10_por_Diag source

ALTER VIEW [dbo].[PECAS_DescriptorCIE10_por_Diag]
AS
SELECT        IDConsulta, [1] AS Diag1Desc, [2] AS Diag2Desc, [3] AS Diag3Desc
FROM            (SELECT        c.idConsulta, CI.NOMBRE, ROW_NUMBER() OVER (PARTITION BY C.idConsulta
                          ORDER BY Cd.principal deSC) AS Contador
FROM            [CON_Consulta] C LEFT JOIN
                         CON_ConsultaDiagnostico AS CD ON c.idConsulta = cd.idConsulta LEFT JOIN
                         Sys_CIE10 AS CI ON Cd.CODCIE10 = ci.id --LEFT JOIN
                       --  Sys_CIE10Capitulo CC ON CC.idCie10Capitulo = CI.CAPITULO
						 ) main PIVOT (MAX(NOMBRE) FOR Contador IN ([1], [2], [3])) AS Descirptor;


-- dbo.PECAS_Diagnosticos source

ALTER VIEW [dbo].[PECAS_Diagnosticos]
AS
SELECT *
FROM (SELECT idIngreso as id,cast([0] as varchar(10)) as OtDiag1,cast([1] as varchar(10)) as OtDiag2, cast([2] as varchar(10)) as OtDiag3,cast([3] as varchar(10)) as OtDiag4
  FROM (
 SELECT I.IdIngreso, cast(idIngresoDiagnostico as float)-(select min(IdIngresoDiagnostico) from INT_IngresoDiagnostico ii where i.idIngreso = ii.idingreso and ii.principal=0) NombreColumna
, codigo
  FROM [INT_IngresoDiagnostico] i INNER JOIN
  sys_cie10 cie ON cie.id = I.idDiagnostico 
  where principal = 0
  ) AS SOURCE
 pivot (max(codigo) for NombreColumna in ([0],[1],[2],[3])) AS AVT) as Diagnostico;


-- dbo.PECAS_EObsetricos1 source

ALTER VIEW dbo.PECAS_EObsetricos1
AS
SELECT     I.idIngreso, 1 AS eventoObs, I.idEventoObstetrico, I.fechaTerminacionEmbarazo, I.edadGestacional, I.paridad, I.tipoDeParto, I.pesoAlNacer, SUBSTRING(I.condicionAlNacer, 1, 1) AS codnacer, 
                      I.condicionAlNacer, SUBSTRING(I.terminacion, 1, 1) AS codter, I.terminacion, CASE WHEN I.idSexo = 3 THEN '1' WHEN I.idSexo = 2 THEN '2' WHEN I.idSexo = 1 THEN '3' END AS idSexo, 
                      s.nombre
FROM         dbo.INT_EventoObstetrico AS I INNER JOIN
                      dbo.Sys_Sexo AS s ON I.idSexo = s.idSexo
WHERE     (I.idEventoObstetrico =
                          (SELECT     MIN(idEventoObstetrico) AS Expr1
                            FROM          dbo.INT_EventoObstetrico
                            WHERE      (idIngreso = I.idIngreso)));


-- dbo.PECAS_EObsetricos2 source

ALTER VIEW dbo.PECAS_EObsetricos2
AS
SELECT     I.idIngreso, 2 AS eventoObs, I.idEventoObstetrico, I.fechaTerminacionEmbarazo, I.edadGestacional, I.paridad, I.tipoDeParto, I.pesoAlNacer, SUBSTRING(I.condicionAlNacer, 1, 1) AS codnacer, 
                      I.condicionAlNacer, SUBSTRING(I.terminacion, 1, 1) AS codter, I.terminacion, CASE WHEN I.idSexo = 3 THEN '1' WHEN I.idSexo = 2 THEN '2' WHEN I.idSexo = 1 THEN '3' END AS idSexo, 
                      s.nombre
FROM         dbo.INT_EventoObstetrico AS I INNER JOIN
                      dbo.Sys_Sexo AS s ON I.idSexo = s.idSexo
WHERE     (I.idEventoObstetrico =
                          (SELECT     MIN(idEventoObstetrico) + 1 AS Expr1
                            FROM          dbo.INT_EventoObstetrico
                            WHERE      (idIngreso = I.idIngreso)));


-- dbo.PECAS_EObsetricos3 source

ALTER VIEW dbo.PECAS_EObsetricos3
AS
SELECT     I.idIngreso, 3 AS eventoObs, I.idEventoObstetrico, I.fechaTerminacionEmbarazo, I.edadGestacional, I.paridad, I.tipoDeParto, I.pesoAlNacer, SUBSTRING(I.condicionAlNacer, 1, 1) AS codnacer, 
                      I.condicionAlNacer, SUBSTRING(I.terminacion, 1, 1) AS codter, I.terminacion, CASE WHEN I.idSexo = 3 THEN '1' WHEN I.idSexo = 2 THEN '2' WHEN I.idSexo = 1 THEN '3' END AS idSexo, 
                      s.nombre
FROM         dbo.INT_EventoObstetrico AS I INNER JOIN
                      dbo.Sys_Sexo AS s ON I.idSexo = s.idSexo
WHERE     (I.idEventoObstetrico =
                          (SELECT     MIN(idEventoObstetrico) + 2 AS Expr1
                            FROM          dbo.INT_EventoObstetrico
                            WHERE      (idIngreso = I.idIngreso)));


-- dbo.PECAS_EObsetricos4 source

ALTER VIEW dbo.PECAS_EObsetricos4
AS
SELECT     I.idIngreso, 4 AS eventoObs, I.idEventoObstetrico, I.fechaTerminacionEmbarazo, I.edadGestacional, I.paridad, I.tipoDeParto, I.pesoAlNacer, SUBSTRING(I.condicionAlNacer, 1, 1) AS codnacer, 
                      I.condicionAlNacer, SUBSTRING(I.terminacion, 1, 1) AS codter, I.terminacion, CASE WHEN I.idSexo = 3 THEN '1' WHEN I.idSexo = 2 THEN '2' WHEN I.idSexo = 1 THEN '3' END AS idSexo, 
                      s.nombre
FROM         dbo.INT_EventoObstetrico AS I INNER JOIN
                      dbo.Sys_Sexo AS s ON I.idSexo = s.idSexo
WHERE     (I.idEventoObstetrico =
                          (SELECT     MIN(idEventoObstetrico) + 3 AS Expr1
                            FROM          dbo.INT_EventoObstetrico
                            WHERE      (idIngreso = I.idIngreso)));


-- dbo.PECAS_EObsetricos5 source

ALTER VIEW dbo.PECAS_EObsetricos5
AS
SELECT     I.idIngreso, 5 AS eventoObs, I.idEventoObstetrico, I.fechaTerminacionEmbarazo, I.edadGestacional, I.paridad, I.tipoDeParto, I.pesoAlNacer, SUBSTRING(I.condicionAlNacer, 1, 1) AS codnacer, 
                      I.condicionAlNacer, SUBSTRING(I.terminacion, 1, 1) AS codter, I.terminacion, CASE WHEN I.idSexo = 3 THEN '1' WHEN I.idSexo = 2 THEN '2' WHEN I.idSexo = 1 THEN '3' END AS idSexo, 
                      s.nombre
FROM         dbo.INT_EventoObstetrico AS I INNER JOIN
                      dbo.Sys_Sexo AS s ON I.idSexo = s.idSexo
WHERE     (I.idEventoObstetrico =
                          (SELECT     MIN(idEventoObstetrico) + 4 AS Expr1
                            FROM          dbo.INT_EventoObstetrico
                            WHERE      (idIngreso = I.idIngreso)));


-- dbo.PECAS_GrupoCIE10_por_Diag source

ALTER VIEW [dbo].[PECAS_GrupoCIE10_por_Diag]
AS
SELECT     IDConsulta, [1] AS Diag1Grupo, [2] AS Diag2Grupo, [3] AS Diag3Grupo
FROM         (SELECT c.idConsulta,CI.GRUPOCIE10, ROW_NUMBER() OVER (PARTITION BY C.idConsulta
                       ORDER BY Cd.principal deSC) AS Contador
FROM         [CON_Consulta] C LEFT JOIN
                       CON_ConsultaDiagnostico AS CD ON c.idConsulta = cd.idConsulta LEFT JOIN
                       Sys_CIE10 AS CI ON Cd.CODCIE10 = ci.id --LEFT JOIN
					--   Sys_CIE10Capitulo CC ON CC.idCie10Capitulo = CI.CAPITULO
					   ) main PIVOT (MAX(GRUPOCIE10) FOR Contador IN ([1], [2], [3])) AS GrupoCIE10;


-- dbo.PECAS_ProceQuiruj source

ALTER VIEW dbo.PECAS_ProceQuiruj
AS
SELECT IdIngreso, [1] as P1 ,[2] as P2,[3] as P3,[4] as P4,[5] as P5,[6] as P6,[7] as P7,[8] as P8 FROM (

SELECT  I.IdIngreso,pq.Codigo, ROW_NUMBER() OVER (PARTITION BY I.IdIngreso ORDER BY ipq.fecha ASC)  AS Contador 

FROM [INT_Ingreso] i left JOIN
     INT_IngresoProcedimientoQuirurjico AS Ipq ON I.idIngreso = Ipq.idIngreso LEFT JOIN
     INT_ProcedimientoQuirurjico AS PQ ON Ipq.idProcedimientoQuirurjico = PQ.idProcedimientoQuirurjico) main

PIVOT
(

MAX(Codigo)

FOR Contador in ([1],[2],[3],[4],[5],[6],[7],[8])) as pvt;


-- dbo.PECAS_RelHistoriaClinicaEfector source

ALTER VIEW [dbo].[PECAS_RelHistoriaClinicaEfector]
AS
SELECT idefector,idPaciente,historiaClinica, max(fechaRegistro) as fecha
  FROM [dbo].[Sys_RelHistoriaClinicaEfector]
group by idefector,idPaciente,historiaClinica;


-- dbo.PECAS_TurnoAsistencia source

ALTER VIEW [dbo].[PECAS_TurnoAsistencia]
AS
SELECT idturno, max(fechaAsistencia) as fecha
  FROM [dbo].[CON_TurnoAsistencia]
group by idturno;


-- dbo.Prestaciones_Por_Guardia source

ALTER VIEW dbo.Prestaciones_Por_Guardia
AS
SELECT     ID, [1] AS Prestacion_1, [2] AS Prestacion_2, [3] AS Prestacion_3, [4] AS Prestacion_4, [5] AS Prestacion_5, [6] AS Prestacion_6
FROM         (SELECT g.id, GTP.nombre , ROW_NUMBER() OVER (PARTITION BY g.id
                       ORDER BY g.ingreso_fechaHora ASC) AS Contador
FROM         [SIntegralH].[dbo].Guardia_Registros G LEFT JOIN
			 [SIntegralH].[dbo].Guardia_Registros_Practicas GP ON GP.idRegistroGuardia = G.id LEFT JOIN
			 [SIntegralH].[dbo].Guardia_TipoPracticas GTP ON GTP.id = GP.idTipoPractica LEFT JOIN	
             [SIntegralH].[dbo].Guardia_Triage GT ON G.id = GT.registroGuardia) main PIVOT (MAX(nombre) FOR Contador IN ([1], [2], [3], [4], [5], [6])) AS GAAS;


-- dbo.View_DiagnosticoSecundario source

ALTER VIEW dbo.View_DiagnosticoSecundario
AS
SELECT     dbo.CON_ConsultaDiagnostico.idConsulta, dbo.CON_ConsultaDiagnostico.idConsultaDiagnostico AS idAux, dbo.Sys_CIE10.CODIGO AS CodigoCIE10, dbo.Sys_CIE10.Nombre AS NombreCIE10, 
                      dbo.Sys_CIE10.DescripCap AS CapituloCIE10, dbo.Sys_CIE10.C2
FROM         dbo.CON_ConsultaDiagnostico INNER JOIN
                      dbo.Sys_CIE10 ON dbo.Sys_CIE10.ID = dbo.CON_ConsultaDiagnostico.CODCIE10
WHERE     (dbo.CON_ConsultaDiagnostico.principal = 0) AND (dbo.CON_ConsultaDiagnostico.idConsultaDiagnostico IN
                          (SELECT     MIN(idConsultaDiagnostico) AS idAux
                            FROM          dbo.CON_ConsultaDiagnostico AS CON_ConsultaDiagnostico_1
                            WHERE      (principal = 0)
                            GROUP BY idConsulta));


-- dbo.int_diagnosticoprincipal source

ALTER view [dbo].[int_diagnosticoprincipal] as
 
 select Id.idIngreso,  C.CODIGO +  ' ' + C.nombre as diagnostico
 from INT_IngresoDiagnostico  as ID
inner join Sys_CIE10 as C on ID.idDiagnostico = C.ID 
where Id.principal=1;


-- dbo.pecas_consolidado_consulta source

ALTER view [dbo].[pecas_consolidado_consulta] as
SELECT  Sys_efector.idEfector AS IdEfector,
	Sys_Efector.nombre AS Efector,T.idTurno AS IdTurno,
	T.fecha AS FechaConsulta, T.hora AS HoraTurno,
	cast(DATEPART(YYYY, T.fecha) *100 + DATEPART(MM,T.fecha) as integer) AS Periodo,
	P.numeroDocumento AS DNI,P.apellido AS Apellido, 
	P.nombre AS Nombres,RHE.historiaClinica AS HC,
	CASE WHEN P.idsexo = 3 THEN '1' WHEN P.idsexo = 1 THEN '3' WHEN P.idsexo = 2 THEN '2'  END CodSexo,
	Sx.nombre AS Sexo,P.fechaNacimiento AS FechaNacimiento,	
	CASE WHEN MONTH(P.fechaNacimiento) > MONTH(T.fecha) THEN (YEAR(T.fecha) - YEAR(P.fechaNacimiento) - 1) 
	WHEN MONTH(T.fecha) = MONTH(P.fechaNacimiento) AND DAY(P.fechaNacimiento) > DAY(T.fecha) THEN YEAR(T.fecha) - YEAR(P.fechaNacimiento) - 1 
	ELSE YEAR(T.fecha) - YEAR(P.fechaNacimiento) END AS Edad,
	 CASE WHEN convert(int, DateDiff(day,P.fechaNacimiento,T.fecha)) < 31 THEN 'D'
	WHEN convert(int, DateDiff(day,P.fechaNacimiento,T.fecha)/365) <= 0 THEN 'M'
	ELSE
	'A'
	END AS UniEdad,
	   CASE
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) < 1 
THEN '1'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 1 AND FLOOR(CAST(DATEDIFF(day,P.fechaNacimiento,T.fecha) AS float) / 365) <= 4 
THEN '2'  
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 5 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float)/ 365) <= 14 
THEN '3' 
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 15 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 19 
THEN '4'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 20 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 39
THEN '5'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 40 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 69 
THEN '6'
WHEN FLOOR(CAST(DATEDIFF(day,P.fechaNacimiento,T.fecha) AS float) / 365) >= 70 
THEN '7'
ELSE '8'
END CodRanEdad,	
CASE
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) < 1 
THEN '[1]'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 1 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 4 
THEN '[1 a 4]'  
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 5 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float)/ 365) <= 14 
THEN '[5 a 14]' 
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 15 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 19 
THEN '[15 a 19]'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 20 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 39
THEN '[20 a 39]'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 40 AND FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) <= 69 
THEN '[40 a 69]'
WHEN FLOOR(CAST(DATEDIFF(day, P.fechaNacimiento,T.fecha) AS float) / 365) >= 70 
THEN '[70 y +]'
ELSE 'DESC'
END 
 AS RangoEdad,
C.peso as Peso, C.talla as Talla, C.tAS as TAS, C.tAD as TAD, C.imc as IMC,
 CASE WHEN C.riesgoCardiovascular = 1 THEN
                           cast( 'Menor10%' as varchar(50))
                           WHEN C.riesgoCardiovascular = 2 THEN
                           cast( '10% - Menor 20%'  as varchar(50))
                           WHEN C.riesgoCardiovascular = 3 THEN
                            cast('20% - Menor 30%' as varchar(50))
                           WHEN C.riesgoCardiovascular = 4 THEN
                           cast( '30% - Menor 40%' as varchar(50))
                           WHEN C.riesgoCardiovascular = 5 THEN
                          cast( 'Mayor 40%' as varchar(50))
                           ELSE 
                           cast( 'SIN REGISTRO' as varchar(50))
end 
 as RCVG,
PCZ.Diag1Codigo as Diag1Codigo,
PCC.Diag1Capitulo as [Diag1Capítulo],
PCD.Diag1Desc as Desc1Diag,
--(SELECT [DescripGrupo] FROM [Consolidados_EST].[dbo].[PECAS_CIE10_Grupo] WHERE PCZ.Diag1Codigo = codigo) as Diag1Grupo,
PCZ.Diag2Codigo as Diag2Codigo,
PCC.Diag2Capitulo as [Diag2Capítulo],
PCD.Diag2Desc as Desc2Diag,
--(SELECT [DescripGrupo] FROM [Consolidados_EST].[dbo].[PECAS_CIE10_Grupo] WHERE PCZ.Diag2Codigo = codigo) as Diag2Grupo,
PCZ.Diag3Codigo as Diag3Codigo,
PCC.Diag3Capitulo as [Diag3Capítulo], 
PCD.Diag3Desc as Desc3Diag,
--(SELECT [DescripGrupo] FROM [Consolidados_EST].[dbo].[PECAS_CIE10_Grupo] WHERE PCZ.Diag3Codigo = codigo) as Diag3Grupo,
(Pr.apellido + ', ' + Pr.nombre) AS Profesional,
TPr.nombre AS TipoProfesional,Esp.Codigo AS CodigoEspecialidad,Esp.nombre AS Especialidad,S.unidadOperativa AS CodigoServicio,S.nombre AS Servicio,sb.codigoINDEC AS IdBarrio,
sb.nombre AS [Barrio],l.codigoINDEC AS IdLocalidad,
l.nombre AS Localidad, de.codigoINDEC AS IdDepto, 
de.nombre AS Departamento,pro.codigoINDEC AS [IdPcia],
pro.nombre AS Provincia,pa.codigoINDEC AS IdNacionalidad, 
pa.nombre AS Nacionalidad,
cast(P.calle  as varchar(255)) As Calle,cast(P.numero  as varchar(255)) as Altura,
cast(P.piso  as varchar(255)) as Piso,cast(P.departamento  as varchar(255)) as Depto,
cast(P.manzana  as varchar(255)) as Manzana,
CASE WHEN C10.C2 = 1 THEN 'SI' ELSE 'NO' END ConsC2,
CASE WHEN TP.idTipoPrestacion = 10 THEN	'SI'	ELSE	'NO'	END AS ConsObst,
CASE WHEN CD.PrimerConsulta = 1 THEN 'Primera vez' 	when CD.PrimerConsulta = 2 THEN 'Ulterior' END AS Tipodeconsulta, 
CD.principal AS Principal,cast(CON_ConsultorioTipo.nombre as varchar(255)) as TipoConsultorio,
P.idObraSocial [IdObraSocial],
OS.nombre AS [ObraSocial], Sys_Efector.idTipoEfector AS TipoEfector, 
Sys_TipoEfector.nombre AS DescTipoEfector,
z.idZona as IdZona,
z.Nombre as Zona,
--Consolidado_SIPS.dbo.PECAS_GetSubZona (A.idEfector) AS SubZona,
--	es.IdEfectorSuperior,
	--e.Nombre as EfectorSuperior,
	--'Area Programa ' + es.nombre as AreaPrograma,	
	P.idPaciente as IdPaciente,	
	cast(P.longitud as varchar(255)) as Longitud,
	cast(P.Latitud  as varchar(255)) as Latitud,
	1 AS Cantidad,
CASE WHEN  ur.username IS NULL THEN	
	case 
		when (SELECT username FROM sys_usuario WHERE idusuario=C.idusuarioregistro) is null then
			'SIN CODIFICAR'
		when  (SELECT username FROM sys_usuario WHERE idusuario=C.idusuarioregistro) =cast(pr.numeroDocumento as varchar) then
			'PROFESIONAL'
		else
			'NO PROFESIONAL'
	end
	WHEN cast(pr.numeroDocumento as varchar) = ur.username THEN
		'PROFESIONAL'
	ELSE
		'NO PROFESIONAL'
	END AS codifica , P.telefonoCelular + '-' +P.telefonofijo  as telefono, Ta.fecha as fechaAsistencia
FROM [Sintegralh].[dbo].PECAS_TurnoAsistencia TA INNER JOIN 
     [Sintegralh].[dbo].Con_Turno T ON T.idturno = TA.idTurno LEFT JOIN
     [Sintegralh].[dbo].Con_Consulta C ON TA.IdTurno = C.IdTurno LEFT JOIN
	 [Sintegralh].[dbo].Con_ConsultaDiagnostico CD ON CD.idConsulta = C.idConsulta LEFT JOIN
	 [Sintegralh].[dbo].CON_TipoPrestacion TP on C.idTipoPrestacion = TP.idTipoPrestacion inner JOIN
     [Sintegralh].[dbo].CON_Agenda A ON T.idagenda = A.idagenda inner JOIN
	 [Sintegralh].[dbo].CON_Consultorio on A.idConsultorio = CON_Consultorio.idConsultorio AND A.idefector =  CON_Consultorio.idefector inner join
	 [Sintegralh].[dbo].CON_ConsultorioTipo on CON_Consultorio.idTipoConsultorio = CON_ConsultorioTipo.IdTipoConsultorio LEFT JOIN
	 [Sintegralh].[dbo].PECAS_CODIGOCIE10_por_Diag PCZ ON PCZ.IDConsulta = C.IdConsulta LEFT JOIN
 [Sintegralh].[dbo].PECAS_CapituloCIE10_por_Diag PCC ON PCC.IDConsulta = C.IdConsulta LEFT JOIN
	  [Sintegralh].[dbo].PECAS_DescriptorCIE10_por_Diag PCD ON PCD.IDConsulta = C.IdConsulta LEFT JOIN
	 [Sintegralh].[dbo].PECAS_GrupoCIE10_por_Diag PCG ON PCG.IDConsulta = C.IdConsulta inner JOIN
	 [Sintegralh].[dbo].Sys_CIE10 C10 ON C10.ID = CD.CODCIE10 inner JOIN
	 [Sintegralh].[dbo].sys_Paciente P ON P.idPaciente = T.idPaciente LEFT JOIN
	 [Sintegralh].[dbo].Sys_RelHistoriaClinicaEfector RHE ON P.idPaciente = RHE.idPaciente and P.idefector = rhe.idefector  LEFT JOIN
	 [Sintegralh].[dbo].Sys_Profesional Pr ON A.idprofesional = Pr.idprofesional LEFT JOIN
	 [Sintegralh].[dbo].Sys_TipoProfesional TPr ON TPr.idTipoProfesional= Pr.idTipoProfesional LEFT JOIN 
	 [Sintegralh].[dbo].Sys_Especialidad Esp ON A.idespecialidad = Esp.idespecialidad LEFT JOIN
	 [Sintegralh].[dbo].Sys_Servicio S ON A.idservicio = S.idservicio inner JOIN
	 [Sintegralh].[dbo].Sys_Efector ON A.IdEfector = Sys_Efector.idEfector LEFT JOIN
--	 [Consolidados_EST].[dbo].[PECAS_Efectores] Es ON es.IDEfector =   A.idEfector LEFT join
	-- [Consolidados_EST].[dbo].[PECAS_Efectores] E ON e.IDEfector =  es.idEfectorSuperior LEFT join
	 [Sintegralh].[dbo].Sys_ObraSocial OS ON OS.idObraSocial = P.idObraSocial LEFT JOIN
	 [Sintegralh].[dbo].sys_localidad l ON l.idlocalidad = P.idLocalidad inner JOIN
	 [Sintegralh].[dbo].sys_zona z ON z.idZona = Sys_Efector.IdZona LEFT JOIN	 
	 [Sintegralh].[dbo].sys_departamento de ON de.iddepartamento = P.idDepartamento LEFT JOIN
	 [Sintegralh].[dbo].sys_provincia pro ON pro.idprovincia = P.idProvinciaDomicilio LEFT JOIN	 
	 [Sintegralh].[dbo].sys_pais pa ON pa.idpais = P.idpais LEFT JOIN
	 [Sintegralh].[dbo].sys_barrio sb ON P.IdBarrio = sb.IdBarrio LEFT JOIN
	 [Sintegralh].[dbo].Sys_Sexo Sx ON Sx.idSexo = P.idSexo LEFT JOIN
	 [Sintegralh].[dbo].Sys_TipoEfector ON Sys_TipoEfector.idTipoEfector = Sys_Efector.idTipoEfector LEFT JOIN
	 [Sintegralh].[dbo].Sys_Departamento ON Sys_Departamento.idDepartamento = P.idDepartamento 	left join
	[SSO].dbo.SSO_Users UR  on C.idUsuarioRegistro = UR.id
WHERE  idTurnoEstado < 4 and Cd.principal = 1
 --and (c.fechaRegistro>=getdate()-30
--or ta.fecha>=getdate()-30);


-- dbo.pecas_consolidado_consulta_odontologia source

ALTER view [dbo].[pecas_consolidado_consulta_odontologia] as
SELECT distinct
	Sys_efector.idEfector AS IdEfector,
	Sys_Efector.nombre AS Efector,T.idTurno AS IdTurno,
	T.fecha AS FechaConsulta, T.hora AS HoraTurno,
	cast(DATEPART(YYYY, T.fecha) *100 + DATEPART(MM,T.fecha) as integer) AS Periodo,
	P.numeroDocumento AS DNI,P.apellido AS Apellido, 
	P.nombre AS Nombres,RHE.historiaClinica AS HC,
	CASE WHEN P.idsexo = 3 THEN '1' WHEN P.idsexo = 1 THEN '3' WHEN P.idsexo = 2 THEN '2'  END CodSexo,
	Sx.nombre AS Sexo,P.fechaNacimiento AS FechaNacimiento,	
	

CD.nombre as [ProgramaOdo],
PCZ.codigo as CodigoPrestacion,
PCZ.descripcion as [DescPrestacion],
CO.diente as piezadental,

(Pr.apellido + ', ' + Pr.nombre) AS Profesional,
TPr.nombre AS TipoProfesional,Esp.Codigo AS CodigoEspecialidad,Esp.nombre AS Especialidad,S.unidadOperativa AS CodigoServicio,S.nombre AS Servicio,sb.codigoINDEC AS IdBarrio,
sb.nombre AS [Barrio],l.codigoINDEC AS IdLocalidad,
l.nombre AS Localidad, de.codigoINDEC AS IdDepto, 
de.nombre AS Departamento,pro.codigoINDEC AS [IdPcia],
pro.nombre AS Provincia,pa.codigoINDEC AS IdNacionalidad, 
pa.nombre AS Nacionalidad,
cast(P.calle  as varchar(255)) As Calle,cast(P.numero  as varchar(255)) as Altura,
cast(P.piso  as varchar(255)) as Piso,cast(P.departamento  as varchar(255)) as Depto,
cast(P.manzana  as varchar(255)) as Manzana,
CASE when C.PrimerConsultaOdontologia <>''  then 'Cargada' else 'Pendiente' END AS EstadoFichaOdontologica,
CASE WHEN C.PrimerConsultaOdontologia = 1 THEN 'Primera vez' 	when C.PrimerConsultaOdontologia = 2 THEN 'Ulterior' END AS Tipodeconsulta,
 cast(CON_ConsultorioTipo.nombre as varchar(255)) as TipoConsultorio,
P.idObraSocial [IdObraSocial],
OS.nombre AS [ObraSocial], Sys_Efector.idTipoEfector AS TipoEfector, 
Sys_TipoEfector.nombre AS DescTipoEfector,
z.idZona as IdZona,
z.Nombre as Zona,

	P.idPaciente as IdPaciente,	
	cast(P.longitud as varchar(255)) as Longitud,
	cast(P.Latitud  as varchar(255)) as Latitud,
	1 AS Cantidad , P.telefonoCelular + '-' +P.telefonofijo  as telefono,

CASE WHEN CO.CaraM = 1 THEN 'SI' ELSE 'NO' END AS CaraM ,
CASE WHEN CO.CaraP = 1 THEN 'SI' ELSE 'NO' END AS CaraP ,
CASE WHEN CO.CaraD = 1 THEN 'SI' ELSE 'NO' END AS CaraD,
CASE WHEN CO.CaraO = 1 THEN 'SI' ELSE 'NO' END AS CaraO ,
CASE WHEN CO.CaraV = 1 THEN 'SI' ELSE 'NO' END AS CaraV ,
CASE WHEN CO.CaraL = 1 THEN 'SI' ELSE 'NO' END AS CaraL 
FROM  SIntegralH.[dbo].PECAS_TurnoAsistencia TA INNER JOIN 
     SIntegralH.[dbo].Con_Turno T ON T.idturno = TA.idTurno LEFT JOIN
     SIntegralH.[dbo].Con_Consulta C ON TA.IdTurno = C.IdTurno left JOIN
	  SIntegralH.[dbo].Con_ConsultaOdontologia CO ON C.IdConsulta = CO.IdConsulta left JOIN
	 SIntegralH.[dbo].ODO_Programa CD ON CD.idProgramaOdontologia = C.idProgramaOdontologia LEFT JOIN	
     SIntegralH.[dbo].CON_Agenda A ON T.idagenda = A.idagenda inner JOIN
	 SIntegralH.[dbo].CON_Consultorio on A.idConsultorio = CON_Consultorio.idConsultorio  AND A.idefector =  CON_Consultorio.idefector inner join
	 SIntegralH.[dbo].CON_ConsultorioTipo on CON_Consultorio.idTipoConsultorio = CON_ConsultorioTipo.IdTipoConsultorio LEFT JOIN	
	 SIntegralH.[dbo].odo_nomenclador PCZ ON PCZ.IDnomenclador = CO.IDnomenclador  inner JOIN
	 SIntegralH.[dbo].sys_Paciente P ON P.idPaciente = T.idPaciente LEFT JOIN
	 SIntegralH.[dbo].Sys_RelHistoriaClinicaEfector RHE ON P.idPaciente = RHE.idPaciente and P.idefector = rhe.idefector  LEFT JOIN
	 SIntegralH.[dbo].Sys_Profesional Pr ON A.idprofesional = Pr.idprofesional LEFT JOIN
	 SIntegralH.[dbo].Sys_TipoProfesional TPr ON TPr.idTipoProfesional= Pr.idTipoProfesional LEFT JOIN 
	 SIntegralH.[dbo].Sys_Especialidad Esp ON A.idespecialidad = Esp.idespecialidad LEFT JOIN
	 SIntegralH.[dbo].Sys_Servicio S ON A.idservicio = S.idservicio inner JOIN
	 SIntegralH.[dbo].Sys_Efector ON A.IdEfector = Sys_Efector.idEfector LEFT JOIN
	
	 SIntegralH.[dbo].Sys_ObraSocial OS ON OS.idObraSocial = P.idObraSocial LEFT JOIN
	 SIntegralH.[dbo].sys_localidad l ON l.idlocalidad = P.idLocalidad inner JOIN
	 SIntegralH.[dbo].sys_zona z ON z.idZona = Sys_Efector.IdZona LEFT JOIN	 
	 SIntegralH.[dbo].sys_departamento de ON de.iddepartamento = P.idDepartamento LEFT JOIN
	 SIntegralH.[dbo].sys_provincia pro ON pro.idprovincia = P.idProvinciaDomicilio LEFT JOIN	 
	 SIntegralH.[dbo].sys_pais pa ON pa.idpais = P.idpais LEFT JOIN
	 SIntegralH.[dbo].sys_barrio sb ON P.IdBarrio = sb.IdBarrio LEFT JOIN
	 SIntegralH.[dbo].Sys_Sexo Sx ON Sx.idSexo = P.idSexo LEFT JOIN
	 SIntegralH.[dbo].Sys_TipoEfector ON Sys_TipoEfector.idTipoEfector = Sys_Efector.idTipoEfector LEFT JOIN
	 SIntegralH.[dbo].Sys_Departamento ON Sys_Departamento.idDepartamento = P.idDepartamento LEFT JOIN	
	 SSO.dbo.SSO_Users UR  on C.idUsuarioRegistro = UR.id LEFT JOIN
	 SIntegralH.[dbo].Sys_Profesional pr1 on pr1.numeroDocumento = UR.documento

WHERE  idTurnoEstado < 4 and A.idespecialidad =34;


-- dbo.pecas_consolidado_guardia source

ALTER view [dbo].[pecas_consolidado_guardia] as
SELECT  distinct G.*, E.nombre as Efector, GI.nombre AS IngresoTipo, GE.Nombre AS EgresoTipo, RE.nombre AS Estado, CASE WHEN g.clasificacion = 1 THEN 'Verde' WHEN g.clasificacion = 2 THEN	'Amarillo' WHEN g.clasificacion = 3 THEN GC.nombre 
			END as [NombreClasificacion],(SELECT cast(GD.Observacion as varchar)  FROM [SintegralH].[dbo].Guardia_Registros_Diagnosticos GD WHERE GD.idRegistroGuardia = G.ID AND 
			GD.ID = (SELECT MIN(GD1.ID) FROM [SintegralH].[dbo].Guardia_Registros_Diagnosticos GD1 WHERE GD1.idRegistroGuardia = G.ID)) AS DiagnosticoManual, PPG.Prestacion_1,PPG.Prestacion_2, PPG.Prestacion_3, PPG.Prestacion_4, PPG.Prestacion_5, PPG.Prestacion_6, 
			P.idestado as idEstadoPaciente,P.numeroDocumento AS DNI, P.apellido as ApellidoPaciente,  P.nombre AS NombrePaciente, S.nombre AS Sexo, P.fechaNacimiento AS FechaNacimiento,
			PR.apellido AS ApellidoResponsable, PR.nombre AS NombreResponsable, SO.nombre AS ObraSocial, 	SC.CODIGO AS CodigoCIE10,
			SC.Nombre AS NombreCIE10, GDC.TIPODIAGNOSTICO, GDC.primeravez,1 AS Cantidad			
			FROM  [SintegralH].dbo.Guardia_Registros  as G
			inner JOIN [SintegralH].dbo.Guardia_TiposIngreso GI ON GI.id = G.ingreso_tipo 
			LEFT JOIN [SintegralH].dbo.Guardia_TiposEgresos GE ON GE.id = G.egreso_tipo 
			LEFT JOIN [SintegralH].dbo.Guardia_Registros_Estados RE on RE.id = G.estado_actual 
			LEFT JOIN [SintegralH].dbo.Guardia_Registros_Clasificaciones GC ON G.clasificacion = GC.id 
			inner JOIN	[SintegralH].dbo.Sys_Efector E ON G.idefector = E.idefector 				
			LEFT JOIN [SintegralH].dbo.Guardia_Registros_Diagnosticos_Cie10 GDC ON  GDC.idRegistroGuardia = G.ID 
			INNER JOIN	[SintegralH].dbo.Prestaciones_Por_Guardia PPG ON PPG.id = g.id 
			INNER JOIN	[SintegralH].dbo.Sys_Paciente P ON G.historia = P.idPaciente 
			inner JOIN	[SintegralH].dbo.Sys_Sexo S ON S.idSexo = P.idSexo LEFT JOIN
			[SintegralH].dbo.Sys_Profesional PR ON PR.idProfesional = G.medicoResponsable LEFT JOIN
			[SintegralH].dbo.Sys_ObraSocial SO ON SO.idObrasocial = P.idObrasocial LEFT JOIN
			[SintegralH].dbo.Sys_CIE10 SC ON GDC.idCie10 = SC.ID 
			WHERE 	(GDC.TIPODIAGNOSTICO = 1 OR GDC.TIPODIAGNOSTICO IS NULL);


-- dbo.pecas_consolidado_internaciones source

ALTER view [dbo].[pecas_consolidado_internaciones] as 
	SELECT    DISTINCT 	I.idIngreso as IdIngreso,YEAR(I.fechaEgreso) AS AnioInfo,I.IdIngreso NumInfor,	I.idEfector CodEst,e.Nombre Estab,P.IDPACIENTE,RHC.HistoriaClinica AS HistClin,
		P.Apellido Apellido,P.Nombre Nombre,1 AS CodDocum,P.NumeroDocumento NumDocum,DAY(P.fechaNacimiento) NacDia, MONTH(P.fechaNacimiento) NacMes, YEAR(P.fechaNacimiento) NacAnio,
	--	Consolidado_SIPS.dbo.[PECAS_GetCodigoEdadInternacion] (P.FechaNacimiento,I.fecha) CodUniEdad,
	--Consolidado_SIPS.dbo.PECAS_GetUnidadEdad (P.FechaNacimiento,I.fecha) AS UniEdad,	
	--	Consolidado_SIPS.dbo.PECAS_GetEdad (P.FechaNacimiento,i.fecha)  AS EdadIng,	
	P.FechaNacimiento as FechaNacimiento, 1 AS CodDocumM,	ps.numerodocumento AS NumDocumM,sb.codigoINDEC AS CodEntRes, 
		sb.nombre AS EntRes,l.codigoINDEC AS CodLocRes, l.nombre AS LocRes, de.codigoINDEC AS CodDepRes, de.nombre AS DepRes,pro.codigoINDEC AS CodProvRes, 
		pro.nombre AS ProvRes,pa.codigoINDEC AS CodPaisRes, pa.nombre AS PaisRes, CASE WHEN p.idsexo = 3 THEN	 '1' WHEN p.idsexo = 1 THEN '3' WHEN p.idsexo = 2 THEN '2' END CodSexo,
		s.nombre AS Sexo, OB.CodigoNacion AS CodAsoc, OB.nombre AS Osoc, I.idNivelInstruccion AS CodNivelI, ine.nombre AS NivelInst, I.idSituacionLaboral AS CodSitLab, isi.nombre AS CodSitLab_1,
		o.codigo AS CodOcupac, o.nombre AS Ocupac, i.idTipoIngreso AS CodHospor, ti.nombre AS Hospor, ef.nombre AS Origen, 
		convert(datetime,CONVERT(varchar(10),i.fecha,110) + ' ' + i.hora+':00' ) AS FecIngreso,
		CONVERT(varchar(10), I.fechaEgreso, 103) + ' ' + I.horaEgreso AS FecEgreso, ser.unidadOperativa AS CodServEgre,
		(SELECT X.nombre FROM 
		(SELECT P.IdIngreso, ROW_NUMBER() OVER (PARTITION BY p.IdIngreso ORDER BY P.fechaRegistro DESC) AS RowNumber, P.idServicio, P.fechaRegistro,SS.Nombre
		FROM [sintegralh].[dbo].INT_MovimientoCama AS P INNER join [sintegralh].[dbo].INT_Servicio SS ON SS.idServicio = P.idServicio)  AS X
		WHERE RowNumber=1 AND X.idIngreso = I.idIngreso) ServEgre,	i.idEspecialidad AS CodEspecEgre, se.nombre AS EspecEgre, 
		case when ISNULL(ocp.diasEstada, DATEDIFF(dd,  I.fecha, I.fechaEgreso)) = 0 Then '1' else  ISNULL(ocp.diasEstada, DATEDIFF(dd,  I.fecha, I.fechaEgreso))
		END AS DiasTotEst,	i.idMotivoEgreso AS CodEgresP, CIE.CODIGO AS CodDiagPr, di.OtDiag1 AS OtDiag1, di.OtDiag2 AS OtDiag2, di.OtDiag3 AS OtDiag3, di.OtDiag4 AS OtDiag4,
		CASE WHEN f.idIngreso <> 0 THEN	cast('SI' as varchar(50)) ELSE cast('NO' as varchar(50))  END ProcQuir,	cast(proq.P1 as int)  AS Procquir1, cast(proq.P2 as int)  AS Procquir2, cast(proq.P3 as int)  AS Procquir3, cast(proq.P4 as int)  AS Procquir4, cast(proq.P5 as int)  AS Procquir5,
		cast(proq.P6 as int)  AS Procquir6, cast(proq.P7 as int)  AS Procquir7, cast(proq.P8 as int)  AS Procquir8, d.idDiagnosticoProlongaInternacion AS OtrasCirc,
		CASE WHEN d.fechaFinProlongaInternacion = '1900-01-01 00:00:00.000' THEN 0 ELSE DATEDIFF(DD,i.fechaRegistro,d.fechaFinProlongaInternacion) 
		END DiasOtCirc,	PC.idCausaExterna AS CodCauExtT, ce.nombre AS CauExtT, PC.idLugarCausaExterna AS CodCauExtL, LC.nombre AS CauExtL, PC.Expr1 AS CodCauExt, CONVERT(varchar,eo1.fechaTerminacionEmbarazo,103) AS FecTermEmb,
		eo1.edadGestacional AS EdadGestac, eo1.paridad AS Paridad, eo1.tipoDeParto AS CodTipPart, CASE WHEN eo1.tipoDeParto = 1 THEN	cast('Simple'  as varchar(50))  WHEN eo1.tipoDeParto = 2 THEN cast('Multiple'   as varchar(50))   
		END AS TipPart,	eo1.eventoObs NumEvenOb1, eo1.pesoAlNacer AS PesoNacerRN1, eo1.codnacer as CodCondNacRN1, EO1.condicionAlNacer AS CondNacRN1, eo1.codter as CodTermRN1, eo1.terminacion AS TermRN1,
		EO1.idSexo AS CodSexoRN1, eo1.NOMBRE  AS SexoRN1, eo2.eventoObs NumEvenOb2, eo2.pesoAlNacer AS PesoNacerRN2, eo2.codnacer as CodCondNacRN2, EO2.condicionAlNacer AS CondNacRN2,
		eo2.codter as CodTermRN2, eo2.terminacion AS TermRN2, EO2.idSexo AS CodSexoRN2, eo2.NOMBRE  AS SexoRN2, eo3.eventoObs NumEvenOb3, eo3.pesoAlNacer AS PesoNacerRN3, eo3.codnacer as CodCondNacRN3, 
		EO3.condicionAlNacer AS CondNacRN3, eo3.codter as CodTermRN3, eo3.terminacion AS TermRN3, EO3.idSexo AS CodSexoRN3, eo3.NOMBRE  AS SexoRN3, eo4.eventoObs AS NumEvenOb4, 
		eo4.pesoAlNacer AS PesoNacerRN4, eo4.codnacer as CodCondNacRN4, EO4.condicionAlNacer AS CondNacRN4, eo4.codter as CodTermRN4, eo4.terminacion AS TermRN4, EO4.idSexo AS CodSexoRN4,
		eo4.NOMBRE  AS SexoRN4, eo5.eventoObs NumEvenOb5, eo5.pesoAlNacer AS PesoNacerRN5, eo5.codnacer as CodCondNacRN5, EO5.condicionAlNacer AS CondNacRN5, eo5.codter as CodTermRN5,
		eo5.terminacion AS TermRN5, EO5.idSexo AS CodSexoRN5, eo5.NOMBRE  AS SexoRN5, i.idEfector as Idefector
		FROM [sintegralh].[dbo].INT_Ingreso I inner join 
		[sintegralh].[dbo].Sys_Paciente AS P ON i.idPaciente = P.idPaciente LEFT JOIN
		[sintegralh].[dbo].INT_IngresoDiagnostico AS D ON D.idIngreso = I.idIngreso AND d.principal = 1 left JOIN
		[sintegralh].[dbo].INT_OcupacionCama AS ocp ON ocp.idIngreso = I.idIngreso LEFT JOIN
		[sintegralh].[dbo].PECAS_Diagnosticos  as di on di.id = I.idIngreso left JOIN
		(select idingreso, min(idprocedimientoquirurjico) idprocedimientoquirurjico 
		from [sintegralh].[dbo].INT_IngresoProcedimientoQuirurjico group by idingreso) f on I.idIngreso = f.idIngreso LEFT JOIN
		[sintegralh].[dbo].INT_ProcedimientoQuirurjico AS PQ ON f.idProcedimientoQuirurjico = PQ.idProcedimientoQuirurjico LEFT JOIN
		[sintegralh].[dbo].PECAS_ProceQuiruj  as proq ON proq.idIngreso = i.idIngreso LEFT JOIN
		[sintegralh].[dbo].INT_NivelDeInstruccion INe ON INe.idNivelInstruccion = I.idNivelInstruccion LEFT JOIN                    
		[sintegralh].[dbo].INT_SituacionLaboral ISI ON ISI.idSituacionLaboral = I.idSituacionLaboral LEFT JOIN
		[sintegralh].[dbo].INT_TipoIngreso TI ON TI.idTipoIngreso = I.idTipoIngreso LEFT JOIN 
		[sintegralh].[dbo].INT_TipoEgreso TE ON TE.idtipoEgreso = I.idmotivoegreso LEFT JOIN
		[sintegralh].[dbo].INT_Servicio Se ON Se.idServicio = i.idServicio LEFT JOIN
		[sintegralh].[dbo].Sys_Servicio Ser On Ser.idServicio = i.idServicio Left Join
		[sintegralh].[dbo].PECAS_EObsetricos1 eo1 on i.idingreso = eo1.idingreso left join
		[sintegralh].[dbo].PECAS_EObsetricos2 eo2 on i.idingreso = eo2.idingreso left join
		[sintegralh].[dbo].PECAS_EObsetricos3 eo3 on i.idingreso = eo3.idingreso left join
		[sintegralh].[dbo].PECAS_EObsetricos4 eo4 on i.idingreso = eo4.idingreso left join
		[sintegralh].[dbo].PECAS_EObsetricos5 eo5 on i.idingreso = eo5.idingreso Left join
		[sintegralh].[dbo].Sys_Ocupacion O ON O.idOcupacion = I.idOcupacion LEFT JOIN
		[sintegralh].[dbo].Sys_CIE10 AS Cie ON D.idDiagnostico = Cie.ID LEFT JOIN
		[sintegralh].[dbo].PECAS_CausaExterna PC ON PC.IdIngreso = I.idIngreso Left JOIN
		[sintegralh].[dbo].INT_CausaExterna CE ON PC.IdCausaExterna = ce.IdCausaExterna Left Join
		[sintegralh].[dbo].INT_LugarCausaExterna LC ON PC.idLugarCausaExterna = LC.idLugarCausaExterna LEFT JOIN
		[sintegralh].[dbo].Sys_Sexo S ON S.idSexo = P.idSexo LEFT JOIN
		[sintegralh].[dbo].Sys_ObraSocial OB ON OB.idObraSocial = P.idObraSocial LEFT JOIN	
		[sintegralh].[dbo].SYS_Efector E ON E.idEfector = I.idEfector  LEFT JOIN
		[sintegralh].[dbo].sys_efector ef ON i.idEfectorSolicitante = ef.idefector LEFT JOIN		
		[sintegralh].[dbo].Sys_RelHistoriaClinicaEfector RHC ON RHC.IdEfector = I.idEfector AND rhc.idpaciente = i.idPaciente LEFT JOIN
		[sintegralh].[dbo].Sys_Parentesco ps ON ps.idpaciente = p.idpaciente AND ps.tipoparentesco like 'MADRE' LEFT JOIN
		[sintegralh].[dbo].sys_localidad l ON l.idlocalidad = p.idLocalidad LEFT JOIN	
		[sintegralh].[dbo].sys_departamento de ON de.iddepartamento = p.idDepartamento LEFT JOIN
		[sintegralh].[dbo].sys_provincia pro ON pro.idprovincia = p.idProvinciaDomicilio LEFT JOIN
		[sintegralh].[dbo].sys_pais pa ON pa.idpais = p.idpais LEFT JOIN
		[sintegralh].[dbo].sys_barrio sb ON P.IdBarrio = sb.IdBarrio
		WHERE (I.baja = 0) and (d.Principal = 1 or d.principal is Null or d.principal = 0);


-- dbo.vta_LAB_Aislamiento source

ALTER VIEW [dbo].[vta_LAB_Aislamiento]
AS
SELECT     G.nombre, PG.idProtocolo, PG.observaciones, dbo.LAB_Item.nombre AS item, dbo.LAB_Area.nombre AS area, PG.idItem, PG.atb,
isnull(U.firmaValidacion,'') as firmante
FROM         dbo.LAB_ProtocoloGermen AS PG INNER JOIN
                      dbo.LAB_Germen AS G ON PG.idGermen = G.idGermen INNER JOIN
                      dbo.LAB_Item ON PG.idItem = dbo.LAB_Item.idItem INNER JOIN
                      dbo.LAB_Area ON dbo.LAB_Item.idArea = dbo.LAB_Area.idArea INNER JOIN 
					  sys_usuario as U on U.idusuario= PG.idUsuarioValida
WHERE     (PG.baja = 0) and PG.idusuariovalida>0;


-- dbo.vta_LAB_AnalisisFueraHT source

ALTER VIEW [dbo].[vta_LAB_AnalisisFueraHT]
AS
SELECT     TOP (100) PERCENT I.idItem, I.nombre, I.codigo, I.idArea, A.idTipoServicio
FROM         dbo.LAB_Item AS I INNER JOIN
                      dbo.LAB_Area AS A ON I.idArea = A.idArea
WHERE     (A.baja = 0) AND (I.idItem NOT IN
                          (SELECT     DHT.idItem
                            FROM          dbo.LAB_DetalleHojaTrabajo AS DHT INNER JOIN
                                                   dbo.LAB_HojaTrabajo AS HT ON DHT.idHojaTrabajo = HT.idHojaTrabajo
                            WHERE      (HT.baja = 0))) AND (I.idEfector = I.idEfectorDerivacion) AND (I.idCategoria = 0) AND (I.baja = 0) AND (I.idItem NOT IN
                          (SELECT     idItem
                            FROM          dbo.LAB_Formula
                            WHERE      (baja = 0)));


-- dbo.vta_LAB_Antibiograma source

ALTER VIEW dbo.vta_LAB_Antibiograma
AS
SELECT   CONVERT(varchar, ANTI.numeroAislamiento) + ' ' + G.nombre AS germen, A.descripcion AS antibiotico, 
                      ANTI.resultado + case when  anti.validavalor=1  THEN '    ' + ANTI.valor + ' ug/ml' ELSE '' END AS resultado, ANTI.idProtocolo, i.nombre AS item, 
                      dbo.LAB_Area.nombre AS area, ANTI.idItem, 
                      CASE ANTI.idMetodologia WHEN 0 THEN 'Método por Difusión' WHEN 1 THEN 'CIM' WHEN 2 THEN 'Método Epsilométrico' END AS metodologia, 
                      ANTI.resultado AS sensibilidad, ANTI.idAntibiograma, ANTI.idGermen, anti.numeroAislamiento, U.firmaValidacion as userValida
FROM         dbo.LAB_Antibiograma AS ANTI INNER JOIN
                      dbo.LAB_Germen AS G ON ANTI.idGermen = G.idGermen INNER JOIN
                      dbo.LAB_Antibiotico AS A ON ANTI.idAntibiotico = A.idAntibiotico INNER JOIN
                      dbo.LAB_Item AS i ON ANTI.idItem = i.idItem INNER JOIN
                      dbo.LAB_Area ON i.idArea = dbo.LAB_Area.idArea inner join 
					  sys_usuario as U on U.idusuario= Anti.idusuariovalida 
					  where anti.idusuariovalida>0;


-- dbo.vta_LAB_CalcularValoresReferencia source

ALTER VIEW [dbo].[vta_LAB_CalcularValoresReferencia]
AS
SELECT DISTINCT 
                      P.idProtocolo, VR.idItem, M.nombre AS Metodo, CASE formatoDecimal WHEN 0 THEN CAST(CAST(vr.valorminimo AS int) AS varchar) 
                      WHEN 1 THEN CAST(CAST(vr.valorminimo AS decimal(18, 1)) AS varchar) WHEN 2 THEN CAST(CAST(vr.valorminimo AS decimal(18, 2)) AS varchar) 
                      WHEN 3 THEN CAST(CAST(vr.valorminimo AS decimal(18, 3)) AS varchar) WHEN 4 THEN CAST(CAST(vr.valorminimo AS decimal(18, 4)) AS varchar) 
                      END AS valorminimo, CASE formatoDecimal WHEN 0 THEN CAST(CAST(vr.valormaximo AS int) AS varchar) 
                      WHEN 1 THEN CAST(CAST(vr.valormaximo AS decimal(18, 1)) AS varchar) WHEN 2 THEN CAST(CAST(vr.valormaximo AS decimal(18, 2)) AS varchar) 
                      WHEN 3 THEN CAST(CAST(vr.valormaximo AS decimal(18, 3)) AS varchar) WHEN 4 THEN CAST(CAST(vr.valormaximo AS decimal(18, 4)) AS varchar) 
                      END AS valormaximo, VR.observacion, VR.tipoValor, dbo.LAB_UnidadMedida.nombre AS unidad
FROM         dbo.LAB_DetalleProtocolo AS DP INNER JOIN
                      dbo.LAB_Protocolo AS P ON DP.idProtocolo = P.idProtocolo INNER JOIN
                      dbo.LAB_ValorReferencia AS VR ON DP.idSubItem = VR.idItem AND P.edad > VR.edadDesde AND P.edad <= VR.edadHasta INNER JOIN
                      dbo.LAB_Item ON DP.idSubItem = dbo.LAB_Item.idItem INNER JOIN
                      dbo.LAB_UnidadMedida ON dbo.LAB_Item.idUnidadMedida = dbo.LAB_UnidadMedida.idUnidadMedida LEFT OUTER JOIN
                      dbo.LAB_Metodo AS M ON VR.idMetodo = M.idMetodo
WHERE     (VR.sexo = 'I') OR
                      (P.sexo = VR.sexo);


-- dbo.vta_LAB_Derivaciones source

ALTER VIEW [dbo].[vta_LAB_Derivaciones]

AS
SELECT DISTINCT 
                      TOP (100) PERCENT P.edad, P.unidadEdad, P.sexo, dbo.NumeroProtocolo(P.idProtocolo) AS numero, P.fecha, 
                      P.idEspecialistaSolicitante AS especialista, Pac.numeroDocumento AS dni, Pac.apellido, Pac.nombre, P.idProtocolo, I.descripcion AS determinacion, 
                      dbo.Sys_Efector.nombre AS efectorDerivacion, P.idOrigen, P.idPrioridad, I.idEfectorDerivacion AS idEfector, P.idTipoServicio, I.idArea, I.idItem, 
                      DP.idDetalleProtocolo, CASE WHEN D .estado IS NULL THEN 0 ELSE d .estado END AS estado, U.username, D.observacion, D.resultado, 
                      D.idUsuarioResultado, D.fechaResultado, D.estado AS estadoDerivacion, sol.solicitante ,convert(varchar(10), Pac.fechaNacimiento,103) as fechaNacimiento
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON P.idProtocolo = DP.idProtocolo LEFT OUTER JOIN
                      dbo.LAB_Derivacion AS D ON D.idDetalleProtocolo = DP.idDetalleProtocolo LEFT OUTER JOIN
                      dbo.Sys_Usuario AS U ON U.idUsuario = D.idUsuarioRegistro INNER JOIN
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Item AS I ON P.idEfector <> I.idEfectorDerivacion AND DP.idItem = I.idItem INNER JOIN
                      dbo.Sys_Efector ON I.idEfectorDerivacion = dbo.Sys_Efector.idEfector left join
vta_lab_solicitanteprotocolo as Sol on sol.idprotocolo= P.idprotocolo
WHERE     (P.baja = 0)
GROUP BY P.observacion, P.edad, P.sexo, P.idProtocolo, P.fecha, P.idEspecialistaSolicitante, Pac.numeroDocumento, Pac.apellido, Pac.nombre, P.idProtocolo, 
                      I.descripcion, dbo.Sys_Efector.nombre, P.numero, P.numeroDiario, P.idOrigen, P.idPrioridad, I.idEfectorDerivacion, 
                      P.idTipoServicio, I.idArea, I.idItem, DP.idDetalleProtocolo, U.username, D.observacion, D.estado, P.unidadEdad, D.resultado, D.idUsuarioResultado, 
                      D.fechaResultado,sol.solicitante, Pac.fechaNacimiento;


-- dbo.vta_LAB_DerivacionesEnviadas source

ALTER VIEW dbo.vta_LAB_DerivacionesEnviadas

AS
SELECT  P.edad, P.unidadEdad, P.sexo, dbo.NumeroProtocolo(P.idProtocolo) AS numero, P.fecha, 
                      P.idEspecialistaSolicitante AS especialista, 
                      case when Pac.idestado=2 then 0 else Pac.numeroDocumento end AS dni, Pac.apellido, Pac.nombre, P.idProtocolo, I.descripcion AS determinacion, 
                      dbo.Sys_Efector.nombre AS efectorDerivacion, P.idOrigen, P.idPrioridad, I.idEfectorDerivacion AS idEfector, P.idTipoServicio, I.idArea, I.idItem, 
                      DP.idDetalleProtocolo, CASE WHEN D .estado IS NULL THEN 0 ELSE d .estado END AS estado, U.username, D.observacion, D.resultado, 
                      D.idUsuarioResultado, D.fechaResultado, D.estado AS estadoDerivacion, sol.solicitante ,convert(varchar(10), Pac.fechaNacimiento,103) as fechaNacimiento
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON P.idProtocolo = DP.idProtocolo inner JOIN
                      dbo.LAB_Derivacion AS D ON D.idDetalleProtocolo = DP.idDetalleProtocolo inner JOIN
                      dbo.Sys_Usuario AS U ON U.idUsuario = D.idUsuarioRegistro INNER JOIN
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Item AS I ON P.idEfector <> I.idEfectorDerivacion AND DP.idItem = I.idItem INNER JOIN
                      dbo.Sys_Efector ON I.idEfectorDerivacion = dbo.Sys_Efector.idEfector left join
vta_lab_solicitanteprotocolo as Sol on sol.idprotocolo= P.idprotocolo
WHERE     (P.baja = 0) and D.estado=1;


-- dbo.vta_LAB_DerivacionesPendientes source

ALTER VIEW [dbo].[vta_LAB_DerivacionesPendientes]

AS
SELECT P.edad, P.unidadEdad, P.sexo, dbo.NumeroProtocolo(P.idProtocolo) AS numero, P.fecha, 
                      P.idEspecialistaSolicitante AS especialista,
                       case when Pac.idEstado=2 then  0 else Pac.numeroDocumento end  AS dni, Pac.apellido, Pac.nombre, P.idProtocolo, I.descripcion AS determinacion, 
                      dbo.Sys_Efector.nombre AS efectorDerivacion, P.idOrigen, P.idPrioridad, I.idEfectorDerivacion AS idEfector, P.idTipoServicio, I.idArea, I.idItem, 
                      DP.idDetalleProtocolo, 0 AS estado,'' as username, 
'' as observacion, '' as resultado,  0 as idUsuarioResultado, '19000101' as fechaResultado, 0 AS estadoDerivacion, 
sol.solicitante ,convert(varchar(10), Pac.fechaNacimiento,103) as fechaNacimiento
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON P.idProtocolo = DP.idProtocolo inner JOIN                      
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Item AS I ON DP.idItem = I.idItem INNER JOIN
                      dbo.Sys_Efector ON I.idEfectorDerivacion = dbo.Sys_Efector.idEfector left join
						vta_lab_solicitanteprotocolo as Sol on sol.idprotocolo= P.idprotocolo
WHERE     (P.baja = 0) and       DP.idDetalleProtocolo not in (select idDetalleProtocolo  from    dbo.LAB_Derivacion);


-- dbo.vta_LAB_DetalleResultadosMicrobiologia source

ALTER VIEW dbo.vta_LAB_DetalleResultadosMicrobiologia
AS
SELECT DISTINCT 
                      P.idProtocolo, I.codigo, A.ordenImpresion AS ordenArea, I.ordenImpresion AS orden, A.nombre AS area, I.descripcion AS grupo, 

                      CASE WHEN I1.idCategoria = 1 THEN I1.descripcion ELSE CASE WHEN I.idcategoria = 1 THEN I1.descripcion ELSE I.descripcion END END AS item, DP.resultadoCar, 
                      DP.resultadoNum, CASE WHEN I1.idCategoria = 1 THEN 'Si' ELSE 'No' END AS esTitulo, 
                      CASE WHEN I.idEfectorDerivacion <> i.idefector THEN ED.nombre ELSE '' END AS derivado, DP.unidadMedida AS unidad, REPLACE(DP.metodo, 'Método:', '') 

                      AS metodo, DP.valorReferencia, DP.idDetalleProtocolo AS orden1, DP.trajoMuestra AS muestra, I1.idTipoResultado, 
                      CASE WHEN DP.trajomuestra = 'No' THEN 1 ELSE CASE WHEN I.idEfectorDerivacion <> i.idefector THEN 1 ELSE conResultado END END AS conresultado, 
                      I1.formatoDecimal, CASE I1.formatoDecimal WHEN 0 THEN CAST(resultadonum AS int) END AS formato0, 
                      CASE I1.formatoDecimal WHEN 1 THEN CAST(resultadonum AS decimal(18, 1)) END AS formato1, 
                      CASE I1.formatoDecimal WHEN 2 THEN CAST(resultadonum AS decimal(18, 2)) END AS formato2, 
                      CASE I1.formatoDecimal WHEN 3 THEN CAST(resultadonum AS decimal(18, 3)) END AS formato3, 
                      CASE I1.formatoDecimal WHEN 4 THEN CAST(resultadonum AS decimal(18, 4)) END AS formato4, I.idArea, DP.idUsuarioValida, DP.idDetalleProtocolo, 
                      CASE WHEN U.idUsuario IS NULL THEN '' ELSE U.firmaValidacion END AS firmante, I1.codigo AS codigo2, DP.idSubItem, DP.observaciones AS observacionDetalle, 
                      DP.idUsuarioValidaObservacion
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON DP.idProtocolo = P.idProtocolo INNER JOIN
                      dbo.LAB_Item AS I ON DP.idItem = I.idItem AND DP.idEfector = I.idEfector INNER JOIN
                      dbo.LAB_Item AS I1 ON DP.idSubItem = I1.idItem AND DP.idEfector = I1.idEfector INNER JOIN
                      dbo.LAB_Area AS A ON I.idArea = A.idArea INNER JOIN
                      dbo.Sys_Efector AS ED ON I.idEfectorDerivacion = ED.idEfector LEFT OUTER JOIN
                      dbo.Sys_Usuario AS U ON U.idUsuario = DP.idUsuarioValida
WHERE     (P.baja = 0) AND (P.idTipoServicio = 3) AND (DP.idUsuarioValida > 0) OR
                      (P.baja = 0) AND (P.idTipoServicio = 3) AND (DP.idUsuarioValidaObservacion > 0);


-- dbo.vta_LAB_ESTAD_EXPORTARPRODUCCION source

ALTER VIEW [dbo].[vta_LAB_ESTAD_EXPORTARPRODUCCION]
AS
SELECT DISTINCT TOP (100) PERCENT P.idProtocolo, P.idEfector, P.idOrigen, P.fecha, I.codigo, I.nombre, 
isnull( I.codigoNomenclador,'') as codigoNomenclador, A.nombre AS area
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON P.idProtocolo = DP.idProtocolo INNER JOIN
                      dbo.LAB_Item AS I ON DP.idItem = I.idItem INNER JOIN
                      dbo.LAB_Area AS A ON I.idArea = A.idArea
WHERE     (P.baja = 0) AND (DP.idUsuarioValida > 0) AND (I.tipo = 'P') 
and (month( P.fecha)= month(getdate())-1) 
and  (P.fecha>= '20120101')
and  (P.fecha<= '20121231');


-- dbo.vta_LAB_Embarazadas source

ALTER VIEW [dbo].[vta_LAB_Embarazadas]
AS
SELECT DISTINCT idProtocolo, idDiagnostico, 'EMB' AS diagnostico
FROM         dbo.LAB_ProtocoloDiagnostico AS pd
WHERE     (idDiagnostico = 11999);


-- dbo.vta_LAB_EncabezadoResultadosMicrobiologia source

ALTER  view [dbo].[vta_LAB_EncabezadoResultadosMicrobiologia] as
SELECT DISTINCT 
                      P.idProtocolo, P.estado, Pac.apellido, Pac.nombre, P.edad, P.unidadEdad, CONVERT(varchar(10), Pac.fechaNacimiento, 103) AS fechaNacimiento, P.sexo, 
                      Pac.numeroDocumento, CONVERT(varchar(10), P.fecha, 103) AS fecha, P.fecha AS fecha1, CASE WHEN ltrim(Pac.calle) 
                      = '' THEN Pac.referencia ELSE Pac.calle + ' ' + CONVERT(varchar(10), Pac.numero) + Pac.referencia END AS domicilio, Pac.historiaClinica AS HC, 
                      Pri.nombre AS prioridad, O.nombre AS origen, CONVERT(varchar(10), P.fechaRetiro, 103) AS fechaEntrega, dbo.NumeroProtocolo(P.idProtocolo) AS numero, 
                      dbo.ImprimeHiv(P.idProtocolo) AS hiv, UPPER(Prof.solicitante) AS solicitante, dbo.LAB_SectorServicio.nombre AS sector, P.sala, P.cama, 
                      CASE WHEN PD.iddiagnostico = 11999 THEN 'E' ELSE '' END AS embarazo, P.observacionesResultados AS observaciones, M.nombre AS tipoMuestra
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Origen AS O ON P.idOrigen = O.idOrigen INNER JOIN
                      dbo.LAB_Prioridad AS Pri ON P.idPrioridad = Pri.idPrioridad INNER JOIN
                      dbo.LAB_SectorServicio ON P.idSector = dbo.LAB_SectorServicio.idSectorServicio LEFT OUTER JOIN
                      dbo.LAB_Muestra AS M ON P.idMuestra = M.idMuestra LEFT OUTER JOIN
                      dbo.vta_LAB_SolicitanteProtocolo AS Prof ON P.idProtocolo = Prof.idProtocolo LEFT OUTER JOIN
                      dbo.vta_LAB_Embarazadas AS PD ON PD.idProtocolo = P.idProtocolo
WHERE     (P.baja = 0) AND (P.idTipoServicio = 3);


-- dbo.vta_LAB_ExportaDetalleResultados source

ALTER VIEW [dbo].[vta_LAB_ExportaDetalleResultados]
AS
SELECT DISTINCT 
                      P.idProtocolo, P.idEfector, I.codigoNomenclador, I.codigo, A.ordenImpresion AS ordenArea, I.ordenImpresion AS orden, A.nombre AS area, I.descripcion AS grupo, 
                      CASE WHEN I1.idCategoria = 1 THEN I1.descripcion ELSE CASE WHEN I.idcategoria = 1 THEN I1.descripcion ELSE I.descripcion END END AS item, DP.observaciones,
                       CASE WHEN I1.idCategoria = 1 THEN 'Si' ELSE 'No' END AS esTitulo, CASE WHEN I.idEfectorDerivacion <> i.idefector THEN ED.nombre ELSE '' END AS derivado, 
                      DP.unidadMedida AS unidad, dbo.ImprimeHiv(P.idProtocolo) AS hiv, DP.metodo, DP.valorReferencia, DP.idDetalleProtocolo AS orden1, DP.trajoMuestra AS muestra, 
                      CASE WHEN DP.trajomuestra = 'No' THEN 1 ELSE CASE WHEN I.idEfectorDerivacion <> i.idefector THEN 1 ELSE conResultado END END AS conresultado, 
                      CASE WHEN I1.idTipoResultado <> 1 THEN DP.resultadoCar ELSE CASE I1.formatoDecimal WHEN 0 THEN CAST(CAST(resultadonum AS int) AS varchar(50)) 
                      WHEN 1 THEN CAST(CAST(resultadonum AS decimal(18, 1)) AS varchar(50)) WHEN 2 THEN CAST(CAST(resultadonum AS decimal(18, 2)) AS varchar(50)) 
                      WHEN 3 THEN CAST(CAST(resultadonum AS decimal(18, 3)) AS varchar(50)) WHEN 4 THEN CAST(CAST(resultadonum AS decimal(18, 4)) AS varchar(50)) 
                      END END AS resultado, DP.idDetalleProtocolo, I1.codigo AS codigo2, U.apellido+ ' ' +  U.nombre as profesional_val
FROM         LAB_Protocolo AS P INNER JOIN
                      LAB_DetalleProtocolo AS DP ON DP.idProtocolo = P.idProtocolo INNER JOIN
                      LAB_Item AS I ON DP.idItem = I.idItem AND DP.idEfector = I.idEfector INNER JOIN
                      LAB_Item AS I1 ON DP.idSubItem = I1.idItem AND DP.idEfector = I1.idEfector INNER JOIN
                      LAB_Area AS A ON I.idArea = A.idArea INNER JOIN
                      Sys_Efector AS ED ON I.idEfectorDerivacion = ED.idEfector INNER JOIN
                      Sys_Usuario AS U ON DP.idUsuarioValida = U.idUsuario
WHERE     (P.idProtocolo IN
                          (SELECT     idProtocolo
                            FROM          dbo.vta_LAB_ExportaEncabezadoResultados));


-- dbo.vta_LAB_ExportaEncabezadoResultados source

ALTER VIEW [dbo].[vta_LAB_ExportaEncabezadoResultados]
AS
SELECT DISTINCT   P.idProtocolo, P.idEfector, Pac.apellido, Pac.nombre, P.edad, 
                     CASE P.unidadEdad WHEN 0 THEN 'Años' WHEN 1 THEN 'Meses' WHEN 2 THEN 'Dias' END AS unidadEdad, CONVERT(varchar(10), 
                     Pac.fechaNacimiento, 103) AS fechaNacimiento, P.sexo, Pac.numeroDocumento, CONVERT(varchar(10), P.fecha, 103) AS fecha, P.fecha AS fecha1, 
                      Pac.referencia  AS domicilio, Pac.historiaClinica AS HC, Pri.nombre AS prioridad, O.nombre AS origen, dbo.NumeroProtocolo(P.idProtocolo) 
                      AS numero, dbo.ImprimeHiv(P.idProtocolo) AS hiv, UPPER(Prof.solicitante) AS solicitante, SS.nombre AS sector, P.sala, P.cama, 
                      CASE WHEN PD.iddiagnostico IS NULL THEN '' ELSE 'E' END AS embarazo, ES.nombre AS EfectorSolicitante
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Origen AS O ON P.idOrigen = O.idOrigen INNER JOIN
                      dbo.LAB_Prioridad AS Pri ON P.idPrioridad = Pri.idPrioridad LEFT OUTER JOIN
                      dbo.vta_LAB_SolicitanteProtocolo AS Prof ON P.idProtocolo = Prof.idProtocolo LEFT OUTER JOIN
                      dbo.vta_LAB_Embarazadas AS PD ON PD.idProtocolo = P.idProtocolo INNER JOIN
                      dbo.LAB_SectorServicio AS SS ON SS.idSectorServicio = P.idSector INNER JOIN
                      dbo.Sys_Efector AS ES ON ES.idEfector = P.idEfectorSolicitante
WHERE    (P.idProtocolo IN
                          (SELECT DISTINCT idProtocolo
                            FROM          dbo.LAB_DetalleProtocolo
                            WHERE      (CONVERT(varchar, fechaValida, 103) = CONVERT(varchar, GETDATE(), 103)))) AND (P.baja = 0) 
AND                       (Pac.idEstado = 1) 
--and Pac.numeroDocumento= 7871704;


-- dbo.vta_LAB_GeneraCodigoBarras source

ALTER VIEW [dbo].[vta_LAB_GeneraCodigoBarras]
AS
SELECT DISTINCT 
                      P.idProtocolo, I.idArea, dbo.NumeroProtocolo(P.idProtocolo) AS numeroP, P.idEfectorSolicitante, P.idOrigen, P.idPrioridad, P.idSector, P.idTipoServicio, 
                      CASE WHEN I.etiquetaAdicional = 1 THEN substring (I.nombre,0,20) ELSE substring(A.nombre,0,20) END AS area, P.fecha, O.nombre AS Origen, SS.prefijo AS Sector, P.numeroOrigen, 
                      0 as numeroDocumento, I.codificaHiv as apellido , P.sexo, CONVERT(varchar, P.edad) 
                      + '' + CASE P.unidadEdad WHEN 0 THEN 'a' WHEN 1 THEN 'm' WHEN 2 THEN 'd' END AS edad, DP.conResultado, P.numero, P.numeroDiario, P.numeroTipoServicio, 
                      P.numeroSector, '' AS pacientecodificado,  P.idMuestra
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON P.idProtocolo = DP.idProtocolo INNER JOIN
                      dbo.LAB_Item AS I ON DP.idSubItem = I.idItem INNER JOIN
                      dbo.LAB_Area AS A ON I.idArea = A.idArea INNER JOIN
                      dbo.LAB_Origen AS O ON P.idOrigen = O.idOrigen INNER JOIN
                      dbo.LAB_SectorServicio AS SS ON P.idSector = SS.idSectorServicio 
Where P.baja=0;


-- dbo.vta_LAB_GeneraCodigoBarrasGeneral source

ALTER  VIEW [dbo].[vta_LAB_GeneraCodigoBarrasGeneral]
AS
SELECT DISTINCT 
                      P.idProtocolo, 0 AS idArea, dbo.NumeroProtocolo(P.idProtocolo) AS numeroP, P.idEfectorSolicitante, P.idOrigen, P.idPrioridad, P.idSector, P.idTipoServicio, '' AS area, 
                      P.fecha, O.nombre AS Origen, SS.prefijo AS Sector, P.numeroOrigen, 0 as numeroDocumento, CONVERT(bit,0) as apellido, P.sexo, 
                      CONVERT(varchar, P.edad)  + CASE P.unidadEdad WHEN 0 THEN 'a' WHEN 1 THEN 'm' WHEN 2 THEN 'd' END AS edad, 0 AS conResultado, P.numero, 
                      P.numeroDiario, P.numeroTipoServicio, P.numeroSector, '' as pacientecodificado, P.idMuestra
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.LAB_Origen AS O ON P.idOrigen = O.idOrigen INNER JOIN
                      dbo.LAB_SectorServicio AS SS ON P.idSector = SS.idSectorServicio 
 where P.baja=0;


-- dbo.vta_LAB_GruposEtareos source

ALTER VIEW [dbo].[vta_LAB_GruposEtareos]
AS
SELECT DISTINCT 
        P.idProtocolo, ISNULL(
                         
	         CASE 
                  WHEN P.unidadEdad = 2 OR
                      (P.unidadEdad = 1 AND P.edad < 6) THEN COUNT(*) 
                  END, 0) AS [<6 meses], 
			
			ISNULL(CASE WHEN P.unidadedad = 1 AND P.edad >= 6 AND P.edad <=  11 THEN COUNT(*) END, 0) AS [6 a 11 meses],
            ISNULL(CASE WHEN (P.edad = 1 AND P.unidadedad = 0) OR P.unidadedad = 1 AND (P.edad >= 12 AND P.edad <= 23) THEN COUNT(*) END, 0) AS [12 a 23 meses],
            ISNULL(CASE WHEN P.edad >= 2 AND P.edad <= 4   AND P.unidadedad = 0 THEN COUNT(*) END, 0)AS [2 a 4 años],   
            ISNULL(CASE WHEN P.edad >= 5 AND P.edad <= 9   AND P.unidadedad = 0 THEN COUNT(*) END, 0)AS [5 a 9 años], 
            ISNULL(CASE WHEN P.edad >= 10 AND P.edad <= 14 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [10 a 14 años], 
            ISNULL(CASE WHEN P.edad >= 15 AND P.edad <= 19 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [15 a 19 años], 
            ISNULL(CASE WHEN P.edad >= 20 AND P.edad <= 24 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [20 a 24 años], 
            ISNULL(CASE WHEN P.edad >= 25 AND P.edad <= 34 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [25 a 34 años], 
            ISNULL(CASE WHEN P.edad >= 35 AND P.edad <= 44 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [35 a 44 años], 
            ISNULL(CASE WHEN P.edad >= 45 AND P.edad <= 54 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [45 a 54 años], 
            ISNULL(CASE WHEN P.edad >= 55 AND P.edad <= 64 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [55 a 64 años], 
            ISNULL(CASE WHEN P.edad >= 65 AND P.edad <= 74 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [65 a 74 años], 
			ISNULL(CASE WHEN P.edad >= 75 AND P.unidadedad = 0 THEN COUNT(*) END, 0) AS [75 y +], ISNULL(CASE WHEN P.Sexo = 'M' THEN COUNT(*) END, 0) AS M, 
             ISNULL(CASE WHEN P.Sexo = 'F' THEN COUNT(*) END, 0) AS F, ISNULL(CASE WHEN P.Sexo = 'I' THEN COUNT(*) END, 0) AS I, ISNULL(CASE WHEN E.iddiagnostico = 11999 THEN COUNT(*) END, 0) AS E
FROM            dbo.LAB_Protocolo AS P LEFT OUTER JOIN
                         dbo.vta_LAB_Embarazadas AS E ON P.idProtocolo = E.idProtocolo
GROUP BY P.idProtocolo, P.unidadEdad, P.edad, P.sexo, E.idDiagnostico;


-- dbo.vta_LAB_ImprimirResultados source

ALTER view [dbo].[vta_LAB_ImprimirResultados] as
SELECT DISTINCT 
                      P.idProtocolo, P.estado, I.codigo, A.ordenImpresion AS ordenArea, I.ordenImpresion AS orden, Pac.apellido, Pac.nombre, P.edad, P.unidadEdad, 
                      CONVERT(varchar(10), Pac.fechaNacimiento, 103) AS fechaNacimiento, P.sexo, Pac.numeroDocumento, CONVERT(varchar(10), P.fecha, 103) AS fecha, 
                      P.fecha AS fecha1, CASE WHEN ltrim(Pac.calle) = '' THEN Pac.referencia ELSE Pac.calle + ' ' + CONVERT(varchar(10), Pac.numero) 
                      + Pac.referencia END AS domicilio, Pac.historiaClinica AS HC, Pri.nombre AS prioridad, O.nombre AS origen, A.nombre AS area, I.descripcion AS grupo, 
                      CASE WHEN I1.idCategoria = 1 THEN I1.descripcion ELSE CASE WHEN I.idcategoria = 1 THEN I1.descripcion ELSE I.descripcion END END AS item, 
                      DP.resultadoCar+ case when isnull(D.idDerivacion,'')<>'' then  '-  Resultado Obtenido:' + D.resultado else '' end as resultadoCar , DP.resultadoNum, P.observacionesResultados AS observaciones, 
                      CASE WHEN I1.idCategoria = 1 THEN 'Si' ELSE 'No' END AS esTitulo, 
                      CASE WHEN I.idEfectorDerivacion <> i.idefector THEN ED.nombre  ELSE '' END AS derivado, DP.unidadMedida AS unidad, CONVERT(varchar(10), 
                      P.fechaRetiro, 103) AS fechaEntrega, dbo.NumeroProtocolo(P.idProtocolo) AS numero, dbo.ImprimeHiv(P.idProtocolo) AS hiv, DP.metodo, 
                      DP.valorReferencia, DP.idDetalleProtocolo AS orden1, DP.trajoMuestra AS muestra, UPPER(Prof.solicitante) AS solicitante, I1.idTipoResultado, 
                      CASE WHEN DP.trajomuestra = 'No' THEN 1 ELSE CASE WHEN I.idEfectorDerivacion <> i.idefector THEN 1 ELSE conResultado END END AS conresultado,
                       I1.formatoDecimal, CASE I1.formatoDecimal WHEN 0 THEN CAST(resultadonum AS int) END AS formato0, 
                      CASE I1.formatoDecimal WHEN 1 THEN CAST(resultadonum AS decimal(18, 1)) END AS formato1, 
                      CASE I1.formatoDecimal WHEN 2 THEN CAST(resultadonum AS decimal(18, 2)) END AS formato2, 
                      CASE I1.formatoDecimal WHEN 3 THEN CAST(resultadonum AS decimal(18, 3)) END AS formato3, 
                      CASE I1.formatoDecimal WHEN 4 THEN CAST(resultadonum AS decimal(18, 4)) END AS formato4, 
                      dbo.LAB_SectorServicio.nombre AS sector, P.sala, 
                      P.cama, I1.idArea, DP.idUsuarioValida, DP.idDetalleProtocolo, 
CASE WHEN I.idEfectorDerivacion <> i.idefector then '' else
case when I1.idCategoria <> 1  THEN --si es titulo no imprime firmante
CASE WHEN U.idUsuario IS NULL THEN '' ELSE case when U.firmavalidacion='' then U.apellido + ' ' + U.nombre else U.firmavalidacion end END 
else 
 ''
 end 
end
AS firmante,
 I1.codigo AS codigo2, 
                      CASE WHEN PD.iddiagnostico = 11999 THEN 'E' ELSE '' END AS embarazo, DP.idSubItem, DP.observaciones as observacionDetalle, DP.idUsuarioValidaObservacion

FROM         dbo.LAB_Protocolo AS P INNER JOIN                  
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Origen AS O ON P.idOrigen = O.idOrigen INNER JOIN
                      dbo.LAB_Prioridad AS Pri ON P.idPrioridad = Pri.idPrioridad INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON DP.idProtocolo = P.idProtocolo INNER JOIN
                      dbo.LAB_Item AS I ON DP.idItem = I.idItem  INNER JOIN
                      dbo.LAB_Item AS I1 ON DP.idSubItem = I1.idItem  INNER JOIN
                      dbo.LAB_Area AS A ON I1.idArea = A.idArea INNER JOIN
                      dbo.Sys_Efector AS ED ON I.idEfectorDerivacion = ED.idEfector INNER JOIN
                      dbo.LAB_SectorServicio ON P.idSector = dbo.LAB_SectorServicio.idSectorServicio  LEFT OUTER JOIN

                      dbo.vta_LAB_SolicitanteProtocolo AS Prof ON P.idProtocolo = Prof.idProtocolo LEFT OUTER JOIN
                      dbo.Sys_Usuario AS U ON U.idUsuario = DP.idUsuarioValida or U.idUsuario = DP.idUsuarioValidaObservacion LEFT OUTER JOIN
                      dbo.vta_LAB_Embarazadas AS PD ON PD.idProtocolo = P.idProtocolo     
                                   left join 
                      lab_derivacion as D on D.iddetalleprotocolo= DP.idDetalleProtocolo

WHERE     (P.baja = 0)   and ( DP.idusuariovalida>0 or DP.idUsuarioValidaObservacion>0);


-- dbo.vta_LAB_ImprimirResultadosMicrobiologia source

ALTER  view dbo.vta_LAB_ImprimirResultadosMicrobiologia as
SELECT DISTINCT 
                      P.idProtocolo, P.estado, I.codigo, A.ordenImpresion AS ordenArea, I.ordenImpresion AS orden, Pac.apellido, Pac.nombre, P.edad, P.unidadEdad, 
                      CONVERT(varchar(10), Pac.fechaNacimiento, 103) AS fechaNacimiento, P.sexo, Pac.numeroDocumento, CONVERT(varchar(10), P.fecha, 103) AS fecha, 
                      P.fecha AS fecha1, CASE WHEN ltrim(Pac.calle) = '' THEN Pac.referencia ELSE Pac.calle + ' ' + CONVERT(varchar(10), Pac.numero) 
                      + Pac.referencia END AS domicilio, Pac.historiaClinica AS HC, Pri.nombre AS prioridad, O.nombre AS origen, A.nombre AS area, I.descripcion AS grupo, 
                      CASE WHEN I1.idCategoria = 1 THEN I1.descripcion ELSE CASE WHEN I.idcategoria = 1 THEN I1.descripcion ELSE I.descripcion END END AS item, 
                      DP.resultadoCar, DP.resultadoNum, P.observacionesResultados AS observaciones, 
                      CASE WHEN I1.idCategoria = 1 THEN 'Si' ELSE 'No' END AS esTitulo, 
                      CASE WHEN I.idEfectorDerivacion <> i.idefector THEN ED.nombre ELSE '' END AS derivado, DP.unidadMedida AS unidad, CONVERT(varchar(10), 
                      P.fechaRetiro, 103) AS fechaEntrega, dbo.NumeroProtocolo(P.idProtocolo) AS numero, dbo.ImprimeHiv(P.idProtocolo) AS hiv, replace( DP.metodo,'Método:','') as metodo, 
                      DP.valorReferencia, DP.idDetalleProtocolo AS orden1, DP.trajoMuestra AS muestra, UPPER(Prof.solicitante) AS solicitante, I1.idTipoResultado, 
                      CASE WHEN DP.trajomuestra = 'No' THEN 1 ELSE CASE WHEN I.idEfectorDerivacion <> i.idefector THEN 1 ELSE conResultado END END AS conresultado,
                       I1.formatoDecimal, CASE I1.formatoDecimal WHEN 0 THEN CAST(resultadonum AS int) END AS formato0, 
                      CASE I1.formatoDecimal WHEN 1 THEN CAST(resultadonum AS decimal(18, 1)) END AS formato1, 
                      CASE I1.formatoDecimal WHEN 2 THEN CAST(resultadonum AS decimal(18, 2)) END AS formato2, 
                      CASE I1.formatoDecimal WHEN 3 THEN CAST(resultadonum AS decimal(18, 3)) END AS formato3, 
                      CASE I1.formatoDecimal WHEN 4 THEN CAST(resultadonum AS decimal(18, 4)) END AS formato4, dbo.LAB_SectorServicio.nombre AS sector, P.sala, 
                      P.cama, I.idArea, DP.idUsuarioValida, DP.idDetalleProtocolo, CASE WHEN U.idUsuario IS NULL 
                      THEN '' ELSE U.firmaValidacion END AS firmante, I1.codigo AS codigo2, 
                      CASE WHEN PD.iddiagnostico = 11999 THEN 'E' ELSE '' END AS embarazo, DP.idSubItem,
--,AB.germen,                   AB.antibiotico, AB.resultado AS resultadoAntibiotico,  
DP.observaciones as observacionDetalle, DP.idUsuarioValidaObservacion
--AISLA.nombre as aislamiento, AISLA.observaciones as observacionesAislamiento
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                    --  dbo.LAB_Configuracion AS Con ON Con.idEfector = P.idEfector INNER JOIN
                      dbo.Sys_Paciente AS Pac ON P.idPaciente = Pac.idPaciente INNER JOIN
                      dbo.LAB_Origen AS O ON P.idOrigen = O.idOrigen INNER JOIN
                      dbo.LAB_Prioridad AS Pri ON P.idPrioridad = Pri.idPrioridad INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON DP.idProtocolo = P.idProtocolo INNER JOIN
                      dbo.LAB_Item AS I ON DP.idItem = I.idItem AND DP.idEfector = I.idEfector INNER JOIN
                      dbo.LAB_Item AS I1 ON DP.idSubItem = I1.idItem AND DP.idEfector = I1.idEfector INNER JOIN
                      dbo.LAB_Area AS A ON I.idArea = A.idArea INNER JOIN
                      dbo.Sys_Efector AS ED ON I.idEfectorDerivacion = ED.idEfector INNER JOIN
                      dbo.LAB_SectorServicio ON P.idSector = dbo.LAB_SectorServicio.idSectorServicio  LEFT OUTER JOIN
                      dbo.vta_LAB_SolicitanteProtocolo AS Prof ON P.idProtocolo = Prof.idProtocolo LEFT OUTER JOIN
                      dbo.Sys_Usuario AS U ON U.idUsuario = DP.idUsuarioValida LEFT OUTER JOIN
                      dbo.vta_LAB_Embarazadas AS PD ON PD.idProtocolo = P.idProtocolo
--left join vta_LAB_Antibiograma AS AB on AB.idProtocolo= P.idProtocolo
--left join vta_LAB_Aislamiento AS AISLA ON AISLA.idProtocolo= P.idProtocolo
WHERE     (P.baja = 0) and P.idtipoServicio=3;


-- dbo.vta_LAB_ImprimirTurno source

ALTER VIEW dbo.vta_LAB_ImprimirTurno
AS
SELECT     TOP (100) PERCENT T.idTurno, CASE datepart(weekday, T .fecha) 
                      WHEN 0 THEN 'Sabado' WHEN 1 THEN 'Domingo' WHEN 2 THEN 'Lunes' WHEN 3 THEN 'Martes' WHEN 4 THEN 'Miercoles' WHEN 5 THEN 'Jueves' WHEN 6 THEN 'Viernes'
                       END + ' ' + CONVERT(varchar(10), T.fecha, 103) AS fecha, T.hora, Pa.numeroDocumento, 
                      CASE WHEN T .idTipoServicio = 1 THEN 'LABORATORIO' ELSE 'MICROBIOLOGIA' END AS servicio, TI.recomendacion, dbo.LAB_Item.nombre AS item, 
                      Pa.idSexo AS sexo, Pa.apellido, Pa.nombre, Pa.fechaNacimiento, Pro.apellido + ' ' + Pro.nombre as medicoSolicitante
FROM         dbo.LAB_Turno AS T INNER JOIN
                      dbo.Sys_Paciente AS Pa ON T.idPaciente = Pa.idPaciente LEFT OUTER JOIN
                      dbo.LAB_TurnoItem AS TI ON T.idTurno = TI.idTurno LEFT OUTER JOIN
                      dbo.LAB_Item ON TI.idItem = dbo.LAB_Item.idItem left outer join
                      dbo.Sys_Profesional as Pro on Pro.idProfesional= T.idEspecialistaSolicitante
ORDER BY T.idTurno, TI.idTurnoItem;


-- dbo.vta_LAB_ItemProtocolo source

ALTER VIEW dbo.vta_LAB_ItemProtocolo

AS
SELECT DISTINCT 
                      DP.idItem, DP.idProtocolo, I.idArea, I.idEfectorDerivacion, CASE WHEN IR.nombre IS NULL THEN i.nombre ELSE ir.nombre END AS nombre
FROM         dbo.LAB_DetalleProtocolo AS DP INNER JOIN
                      dbo.LAB_Item AS I ON DP.idItem = I.idItem LEFT OUTER JOIN
                      dbo.LAB_Item AS IR ON I.idItemReferencia = IR.idItem
WHERE     (I.tipo = 'P');


-- dbo.vta_LAB_ItemQuimicaMaterial source

ALTER VIEW [dbo].[vta_LAB_ItemQuimicaMaterial]
AS
SELECT     idItem, CASE WHEN (nombre LIKE '%orina%') THEN 'O' ELSE 'S' END AS sufijoMaterial
FROM         dbo.LAB_Item
WHERE     (idArea = 11);


-- dbo.vta_LAB_Resultados source

ALTER VIEW dbo.vta_LAB_Resultados
AS
SELECT     TOP (100) PERCENT I2.nombre AS grupo, DP.idSubItem AS idItem, I.nombre AS item, DP.trajoMuestra, DP.resultadoCar, DP.resultadoNum, DP.conResultado, 
                      DP.observaciones, DP.idProtocolo, I.idCategoria, I.idTipoResultado, 
                      CASE WHEN dp.idUsuarioValida > 0 THEN DP.unidadMedida ELSE UM.nombre END AS UnidadMedida, CASE WHEN DP.idusuariovalida > 0 OR
                      DP.idUsuarioValidaObservacion > 0 THEN 2 ELSE CASE WHEN DP.idUsuarioControl > 0 THEN 1 ELSE 0 END END AS estado, DP.valorReferencia, DP.metodo, 
                      CASE WHEN uValida.FirmaValidacion = '' THEN uValida.Apellido + ' ' + uValida.Nombre ELSE uValida.FirmaValidacion END AS userValida, 
                      uCarga.apellido + ' ' + uCarga.nombre AS userCarga, I.idArea, 
                      CASE WHEN dp.idUsuarioValida > 0 THEN DP.formatoValida ELSE I.formatoDecimal END AS formatoDecimal, 
                      CASE WHEN dp.idUsuarioValida = 0 THEN CASE I.formatoDecimal WHEN 0 THEN CAST(resultadonum AS bigint) 
                      END ELSE CASE DP.formatoValida WHEN 0 THEN CAST(resultadonum AS bigint) END END AS formato0, 
                      CASE WHEN dp.idUsuarioValida = 0 THEN CASE I.formatoDecimal WHEN 1 THEN CAST(resultadonum AS decimal(18, 1)) 
                      END ELSE CASE DP.formatoValida WHEN 1 THEN CAST(resultadonum AS decimal(18, 1)) END END AS formato1, 
                      CASE WHEN dp.idUsuarioValida = 0 THEN CASE I.formatoDecimal WHEN 2 THEN CAST(resultadonum AS decimal(18, 2)) 
                      END ELSE CASE DP.formatoValida WHEN 2 THEN CAST(resultadonum AS decimal(18, 2)) END END AS formato2, 
                      CASE WHEN dp.idUsuarioValida = 0 THEN CASE I.formatoDecimal WHEN 3 THEN CAST(resultadonum AS decimal(18, 3)) 
                      END ELSE CASE DP.formatoValida WHEN 3 THEN CAST(resultadonum AS decimal(18, 3)) END END AS formato3, 
                      CASE WHEN dp.idUsuarioValida = 0 THEN CASE I.formatoDecimal WHEN 4 THEN CAST(resultadonum AS decimal(18, 4)) 
                      END ELSE CASE DP.formatoValida WHEN 4 THEN CAST(resultadonum AS decimal(18, 4)) END END AS formato4, 
                      CASE WHEN I.idresultadopordefecto = 0 THEN I.resultadoDefecto ELSE CAST(i.idresultadopordefecto AS varchar) END AS resultadoDefecto, DP.idDetalleProtocolo, 
                      uControl.apellido + ' ' + uControl.nombre AS userControl, A.ordenImpresion AS ordenArea, I2.ordenImpresion AS orden, 
                      CASE WHEN I.codificaHiv = 0 THEN I2.codificaHiv ELSE I.codificaHiv END AS codificaHiv, I2.codigo, 
                      CASE WHEN DP.idUsuarioValidaObservacion > 0 THEN 2 ELSE 0 END AS estadoObservacion, A.nombre AS area, DP.idItem AS idPractica
FROM         dbo.LAB_DetalleProtocolo AS DP INNER JOIN
                      dbo.LAB_Item AS I ON DP.idSubItem = I.idItem INNER JOIN
                      dbo.LAB_Item AS I2 ON DP.idItem = I2.idItem LEFT OUTER JOIN
                      dbo.Sys_Usuario AS uValida ON DP.idUsuarioValida = uValida.idUsuario LEFT OUTER JOIN
                      dbo.Sys_Usuario AS uCarga ON uCarga.idUsuario = DP.idUsuarioResultado LEFT OUTER JOIN
                      dbo.Sys_Usuario AS uControl ON uControl.idUsuario = DP.idUsuarioControl LEFT OUTER JOIN
                      dbo.LAB_UnidadMedida AS UM ON I.idUnidadMedida = UM.idUnidadMedida INNER JOIN
                      dbo.LAB_Area AS A ON I.idArea = A.idArea
ORDER BY I2.codigo;


-- dbo.vta_LAB_SolicitanteProtocolo source

ALTER VIEW [dbo].[vta_LAB_SolicitanteProtocolo]
AS
SELECT     P.idProtocolo, 
                      CASE WHEN P.idEfector <> P.idEfectorSolicitante THEN CASE WHEN P.idEspecialistaSolicitante = 0 THEN E.nombre ELSE E.nombre + ' - ' + SE.Apellido
                       + '  ' + SE.nombre END ELSE CASE WHEN P.idEspecialistaSolicitante = 0 THEN 'No informado' ELSE Prof.apellido + ' ' + Prof.nombre END END AS solicitante
FROM         dbo.LAB_Protocolo AS P INNER JOIN
                      dbo.Sys_Efector AS E ON P.idEfectorSolicitante = E.idEfector LEFT OUTER JOIN
                      dbo.LAB_SolicitanteExterno AS SE ON P.idEspecialistaSolicitante = SE.idSolicitanteExterno LEFT OUTER JOIN
                      dbo.Sys_Profesional AS Prof ON Prof.idProfesional = P.idEspecialistaSolicitante;


-- dbo.vta_ResultadoPivot source

ALTER  VIEW [dbo].[vta_ResultadoPivot]
AS
SELECT     TOP (100) PERCENT dbo.NumeroProtocolo(DP.idProtocolo) AS numero, DP.resultadoNum, DP.idProtocolo, DP.idSubItem AS item, DHT.idHojaTrabajo
FROM           dbo.LAB_DetalleHojaTrabajo AS DHT  INNER JOIN
                      dbo.LAB_DetalleProtocolo AS DP ON DP.idSubItem = DHT.idItem 
WHERE  (DP.trajoMuestra = 'Si')
ORDER BY DHT.idDetalleHojaTrabajo;


-- dbo.vw_aspnet_Applications source

ALTER VIEW [dbo].[vw_aspnet_Applications]
  AS SELECT [dbo].[aspnet_Applications].[ApplicationName], [dbo].[aspnet_Applications].[LoweredApplicationName], [dbo].[aspnet_Applications].[ApplicationId], [dbo].[aspnet_Applications].[Description]
  FROM [dbo].[aspnet_Applications];


-- dbo.vw_aspnet_MembershipUsers source

ALTER VIEW [dbo].[vw_aspnet_MembershipUsers]
  AS SELECT [dbo].[aspnet_Membership].[UserId],
            [dbo].[aspnet_Membership].[PasswordFormat],
            [dbo].[aspnet_Membership].[MobilePIN],
            [dbo].[aspnet_Membership].[Email],
            [dbo].[aspnet_Membership].[LoweredEmail],
            [dbo].[aspnet_Membership].[PasswordQuestion],
            [dbo].[aspnet_Membership].[PasswordAnswer],
            [dbo].[aspnet_Membership].[IsApproved],
            [dbo].[aspnet_Membership].[IsLockedOut],
            [dbo].[aspnet_Membership].[CreateDate],
            [dbo].[aspnet_Membership].[LastLoginDate],
            [dbo].[aspnet_Membership].[LastPasswordChangedDate],
            [dbo].[aspnet_Membership].[LastLockoutDate],
            [dbo].[aspnet_Membership].[FailedPasswordAttemptCount],
            [dbo].[aspnet_Membership].[FailedPasswordAttemptWindowStart],
            [dbo].[aspnet_Membership].[FailedPasswordAnswerAttemptCount],
            [dbo].[aspnet_Membership].[FailedPasswordAnswerAttemptWindowStart],
            [dbo].[aspnet_Membership].[Comment],
            [dbo].[aspnet_Users].[ApplicationId],
            [dbo].[aspnet_Users].[UserName],
            [dbo].[aspnet_Users].[MobileAlias],
            [dbo].[aspnet_Users].[IsAnonymous],
            [dbo].[aspnet_Users].[LastActivityDate]
  FROM [dbo].[aspnet_Membership] INNER JOIN [dbo].[aspnet_Users]
      ON [dbo].[aspnet_Membership].[UserId] = [dbo].[aspnet_Users].[UserId];


-- dbo.vw_aspnet_Profiles source

ALTER VIEW [dbo].[vw_aspnet_Profiles]
  AS SELECT [dbo].[aspnet_Profile].[UserId], [dbo].[aspnet_Profile].[LastUpdatedDate],
      [DataSize]=  DATALENGTH([dbo].[aspnet_Profile].[PropertyNames])
                 + DATALENGTH([dbo].[aspnet_Profile].[PropertyValuesString])
                 + DATALENGTH([dbo].[aspnet_Profile].[PropertyValuesBinary])
  FROM [dbo].[aspnet_Profile];


-- dbo.vw_aspnet_Roles source

ALTER VIEW [dbo].[vw_aspnet_Roles]
  AS SELECT [dbo].[aspnet_Roles].[ApplicationId], [dbo].[aspnet_Roles].[RoleId], [dbo].[aspnet_Roles].[RoleName], [dbo].[aspnet_Roles].[LoweredRoleName], [dbo].[aspnet_Roles].[Description]
  FROM [dbo].[aspnet_Roles];


-- dbo.vw_aspnet_Users source

ALTER VIEW [dbo].[vw_aspnet_Users]
  AS SELECT [dbo].[aspnet_Users].[ApplicationId], [dbo].[aspnet_Users].[UserId], [dbo].[aspnet_Users].[UserName], [dbo].[aspnet_Users].[LoweredUserName], [dbo].[aspnet_Users].[MobileAlias], [dbo].[aspnet_Users].[IsAnonymous], [dbo].[aspnet_Users].[LastActivityDate]
  FROM [dbo].[aspnet_Users];


-- dbo.vw_aspnet_UsersInRoles source

ALTER VIEW [dbo].[vw_aspnet_UsersInRoles]
  AS SELECT [dbo].[aspnet_UsersInRoles].[UserId], [dbo].[aspnet_UsersInRoles].[RoleId]
  FROM [dbo].[aspnet_UsersInRoles];


-- dbo.vw_aspnet_WebPartState_Paths source

ALTER VIEW [dbo].[vw_aspnet_WebPartState_Paths]
  AS SELECT [dbo].[aspnet_Paths].[ApplicationId], [dbo].[aspnet_Paths].[PathId], [dbo].[aspnet_Paths].[Path], [dbo].[aspnet_Paths].[LoweredPath]
  FROM [dbo].[aspnet_Paths];


-- dbo.vw_aspnet_WebPartState_Shared source

ALTER VIEW [dbo].[vw_aspnet_WebPartState_Shared]
  AS SELECT [dbo].[aspnet_PersonalizationAllUsers].[PathId], [DataSize]=DATALENGTH([dbo].[aspnet_PersonalizationAllUsers].[PageSettings]), [dbo].[aspnet_PersonalizationAllUsers].[LastUpdatedDate]
  FROM [dbo].[aspnet_PersonalizationAllUsers];


-- dbo.vw_aspnet_WebPartState_User source

ALTER VIEW [dbo].[vw_aspnet_WebPartState_User]
  AS SELECT [dbo].[aspnet_PersonalizationPerUser].[PathId], [dbo].[aspnet_PersonalizationPerUser].[UserId], [DataSize]=DATALENGTH([dbo].[aspnet_PersonalizationPerUser].[PageSettings]), [dbo].[aspnet_PersonalizationPerUser].[LastUpdatedDate]
  FROM [dbo].[aspnet_PersonalizationPerUser];