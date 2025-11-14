-- CreateTable
CREATE TABLE "student" (
    "admNum" SERIAL NOT NULL,
    "firstName" VARCHAR(50) NOT NULL,
    "middleName" VARCHAR(50),
    "surName" VARCHAR(50) NOT NULL,
    "dateOfBirth" TIMESTAMP(6) NOT NULL,
    "kcpeGrade" VARCHAR(2) NOT NULL,
    "motherId" INTEGER NOT NULL,
    "fatherId" INTEGER NOT NULL,
    "guardianId" INTEGER NOT NULL,

    CONSTRAINT "student_pkey" PRIMARY KEY ("admNum")
);

-- CreateTable
CREATE TABLE "guardian" (
    "id" SERIAL NOT NULL,
    "parentId" INTEGER NOT NULL,
    "childId" INTEGER NOT NULL,

    CONSTRAINT "guardian_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "father" (
    "id" SERIAL NOT NULL,
    "parentId" INTEGER NOT NULL,
    "childId" INTEGER NOT NULL,

    CONSTRAINT "father_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mother" (
    "id" SERIAL NOT NULL,
    "parentId" INTEGER NOT NULL,
    "childId" INTEGER NOT NULL,

    CONSTRAINT "mother_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "parent" (
    "id" SERIAL NOT NULL,
    "nationalId" VARCHAR(50) NOT NULL,
    "firstName" VARCHAR(50) NOT NULL,
    "middleName" VARCHAR(50),
    "surName" VARCHAR(50) NOT NULL,
    "mobile" VARCHAR(10) NOT NULL,
    "email" VARCHAR(50) NOT NULL,

    CONSTRAINT "parent_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "student_motherId_key" ON "student"("motherId");

-- CreateIndex
CREATE UNIQUE INDEX "student_fatherId_key" ON "student"("fatherId");

-- CreateIndex
CREATE UNIQUE INDEX "student_guardianId_key" ON "student"("guardianId");

-- CreateIndex
CREATE UNIQUE INDEX "parent_email_key" ON "parent"("email");

-- AddForeignKey
ALTER TABLE "student" ADD CONSTRAINT "student_motherId_fkey" FOREIGN KEY ("motherId") REFERENCES "mother"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "student" ADD CONSTRAINT "student_fatherId_fkey" FOREIGN KEY ("fatherId") REFERENCES "father"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "student" ADD CONSTRAINT "student_guardianId_fkey" FOREIGN KEY ("guardianId") REFERENCES "guardian"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "guardian" ADD CONSTRAINT "guardian_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "parent"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "father" ADD CONSTRAINT "father_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "parent"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mother" ADD CONSTRAINT "mother_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "parent"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
