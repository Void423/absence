-- CreateEnum
CREATE TYPE "statusSiswa" AS ENUM ('hadir', 'sakit', 'izin', 'alfa');

-- CreateTable
CREATE TABLE "guru" (
    "id" TEXT NOT NULL,
    "nip" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "guru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "student" (
    "id" TEXT NOT NULL,
    "id_kelas" VARCHAR(255) NOT NULL,
    "nisn" VARCHAR(255) NOT NULL,
    "nis" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "username" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "student_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "kelas" (
    "id" TEXT NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "kelas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mapel" (
    "id" TEXT NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "kkm" DECIMAL(5,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "mapel_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tahunAjaran" (
    "id" TEXT NOT NULL,
    "tahunMulai" INTEGER NOT NULL,
    "tahunSelesai" INTEGER NOT NULL,
    "isActive" BOOLEAN NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tahunAjaran_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "guruMapelKelas" (
    "id" TEXT NOT NULL,
    "id_guru" VARCHAR(255) NOT NULL,
    "id_mapel" VARCHAR(255) NOT NULL,
    "id_kelas" VARCHAR(255) NOT NULL,
    "id_tahunAjaran" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "guruMapelKelas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "absensi" (
    "id" TEXT NOT NULL,
    "id_guruMapelKelas" VARCHAR(255) NOT NULL,
    "tanggal" DATE NOT NULL,
    "timeStart" TIME NOT NULL,
    "timeEnd" TIME NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "absensi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "absensiDetail" (
    "id" TEXT NOT NULL,
    "id_absensi" VARCHAR(255) NOT NULL,
    "id_student" VARCHAR(255) NOT NULL,
    "statusKehadiran" "statusSiswa" NOT NULL,
    "keterangan" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "absensiDetail_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nilai" (
    "id" TEXT NOT NULL,
    "id_student" VARCHAR(255) NOT NULL,
    "id_guruMapelKelas" VARCHAR(255) NOT NULL,
    "id_tipeNilai" VARCHAR(255) NOT NULL,
    "nilai" DECIMAL(5,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "nilai_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tipeNilai" (
    "id" TEXT NOT NULL,
    "jenis_nilai" VARCHAR(255) NOT NULL,
    "bobot" DECIMAL(5,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tipeNilai_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "guru_nip_key" ON "guru"("nip");

-- CreateIndex
CREATE UNIQUE INDEX "guru_email_key" ON "guru"("email");

-- CreateIndex
CREATE UNIQUE INDEX "student_nisn_key" ON "student"("nisn");

-- CreateIndex
CREATE UNIQUE INDEX "student_nis_key" ON "student"("nis");

-- CreateIndex
CREATE UNIQUE INDEX "student_username_key" ON "student"("username");

-- AddForeignKey
ALTER TABLE "student" ADD CONSTRAINT "student_id_kelas_fkey" FOREIGN KEY ("id_kelas") REFERENCES "kelas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "guruMapelKelas" ADD CONSTRAINT "guruMapelKelas_id_guru_fkey" FOREIGN KEY ("id_guru") REFERENCES "guru"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "guruMapelKelas" ADD CONSTRAINT "guruMapelKelas_id_mapel_fkey" FOREIGN KEY ("id_mapel") REFERENCES "mapel"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "guruMapelKelas" ADD CONSTRAINT "guruMapelKelas_id_kelas_fkey" FOREIGN KEY ("id_kelas") REFERENCES "kelas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "guruMapelKelas" ADD CONSTRAINT "guruMapelKelas_id_tahunAjaran_fkey" FOREIGN KEY ("id_tahunAjaran") REFERENCES "tahunAjaran"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "absensi" ADD CONSTRAINT "absensi_id_guruMapelKelas_fkey" FOREIGN KEY ("id_guruMapelKelas") REFERENCES "guruMapelKelas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "absensiDetail" ADD CONSTRAINT "absensiDetail_id_absensi_fkey" FOREIGN KEY ("id_absensi") REFERENCES "absensi"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "absensiDetail" ADD CONSTRAINT "absensiDetail_id_student_fkey" FOREIGN KEY ("id_student") REFERENCES "student"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nilai" ADD CONSTRAINT "nilai_id_student_fkey" FOREIGN KEY ("id_student") REFERENCES "student"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nilai" ADD CONSTRAINT "nilai_id_guruMapelKelas_fkey" FOREIGN KEY ("id_guruMapelKelas") REFERENCES "guruMapelKelas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nilai" ADD CONSTRAINT "nilai_id_tipeNilai_fkey" FOREIGN KEY ("id_tipeNilai") REFERENCES "tipeNilai"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
