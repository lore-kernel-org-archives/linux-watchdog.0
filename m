Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351773;
	b=ajxNvgNsy4JfkIWdzB4xIq9Jr7WmguAHu3FE1fS9eSsJpKeCcLllyLM+YErRmCgQtdEr
	 I2WlwhCE8Y1NjD88EuC9Hdk/mEtYwj+xV1Oz44fXZl9xQ7zXd5XVaiY7AtVfyKbaFNTGE
	 C5AzsdH2WCSGzNlEQcBd1jAAog4qYAXlgKsXXvb5CwYTFiAJh8g67mQT9ZMwmLxhygI7x
	 z0COM9j+UeBI39VoqrkGWmel1X8tNAI/c4oMFi7R/d/70WGo7TPWifTDwJFtZ62fMWiOx
	 z+P2oJX9sDGQi1hsLVAJEUwX2nwXU/2IGz3PKmrL56bwW6dB4+wSwa46PiR/KCgZT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351773;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VMSvcaWZ588mFrN3Z3tOP+znB5stkmTcrb84RaOms9E=;
	b=49KQCHf8UGYZA2we/Z8tumbJ8LTq2/yZ/NoV4vAKtpEx4nvXP4YslGvB560ryps+5VbC
	 qUKmcFVdj9zPVqg5U4B6KLIhVnBfzax15WlXHumhOyPgZqoO74guyOfDIMzQwziw4mXSn
	 utuMPUxsKir8ZdAMTM7se5dvZw4E1vpu1lrKA+jrjiLsLIxe43fil6O2thmh7XZE3WS5Q
	 QwPwEk+hyeb4HFqayQBlb88505M8VGBW/FnEIZzhYH3Jw65kf6HMnPBWNq2xJ6Hm9PCi3
	 RCjolmp+ve6jQlpaLDNt0NncjYmwhqA3UYSdE1NVpZlcLY54viHaoaQtBk3oBj30f5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OL7WyQq7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD0E606A32C;
	Fri,  4 Dec 2026 02:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OL7WyQq7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VM
	SvcaWZ588mFrN3Z3tOP+znB5stkmTcrb84RaOms9E=; b=OL7WyQq7p9UPojahUL
	rEvS62pC3rEeYNkygevtPDzZmIrX9BLFdm2Q7F5eYVZrG4n7b9yZD82IJ9ILTxFB
	oXKCEoPukvuZ9ZpMDERwYbh1/Jmtgt2NAGZgySjgcn1NTZ1IMO7bzZS63Ezi8Ehc
	Pmnr1uh529qQ5QIQXvByeEtLk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3VyDbJhJr00m3MQ--.23147S2;
	Fri, 04 Dec 2026 10:35:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
Date: Fri,  4 Dec 2026 10:35:05 +0800
Message-ID: <179635170533.74470.14039483594135636314@163.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3VyDbJhJr00m3MQ--.23147S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr4xWFW7ZF13Kr13WrW7urg_yoWrZry8pr
	1vkF90yw10gF10va47tF1kXrWfGw4kJr12ga1kA395ZF1aqr9FqrnYyF9rXryqgrWrWa1F
	vFnYy34Iyw1fCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCJPtUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Rwg6GsSJtwTkQAA34

A modular Book E watchdog driver can enable watchdog interrupts, but the
exception vectors and kernel handler currently depend on the built-in
spelling of the driver option.

Include the matching exception handling for module configurations too.
Keep the vector, C handler and KVM dispatch guards consistent.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built the PowerPC watchdog exception paths with Clang 18.1.3 and
BOOKE_WDT=m. On 44x, traps.o and head_44x.o gained WatchdogException; on
85xx the change was visible in traps.o, kvm/booke.o and the preprocessed
head_85xx.s; on 64e it was visible in traps.o and exceptions-64e.o. It
was absent in those checks before the patch. No watchdog interrupt was
triggered.

 arch/powerpc/kernel/exceptions-64e.S | 2 +-
 arch/powerpc/kernel/head_44x.S       | 2 +-
 arch/powerpc/kernel/head_85xx.S      | 2 +-
 arch/powerpc/kernel/traps.c          | 2 +-
 arch/powerpc/kvm/booke.c             | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/exceptions-64e.S b/arch/powerpc/kernel/exceptions-64e.S
index 63f6b9f513a43c6c07078918af141bd9b55f19b8..4a47ad68e825a35a4f2cd1d1e5eecfcd6cb5358f 100644
--- a/arch/powerpc/kernel/exceptions-64e.S
+++ b/arch/powerpc/kernel/exceptions-64e.S
@@ -648,7 +648,7 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	bl	special_reg_save
 	CHECK_NAPPING();
 	addi	r3,r1,STACK_INT_FRAME_REGS
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 	bl	WatchdogException
 #else
 	bl	unknown_nmi_exception
diff --git a/arch/powerpc/kernel/head_44x.S b/arch/powerpc/kernel/head_44x.S
index 25642e802ed3da4397ce18537e828d0149bc0d69..3b3c4837bb74140fc010dbd5882a462252adab33 100644
--- a/arch/powerpc/kernel/head_44x.S
+++ b/arch/powerpc/kernel/head_44x.S
@@ -294,7 +294,7 @@ interrupt_base:
 
 	/* Watchdog Timer Interrupt */
 	/* TODO: Add watchdog support */
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 	CRITICAL_EXCEPTION(0x1020, WATCHDOG, WatchdogTimer, WatchdogException)
 #else
 	CRITICAL_EXCEPTION(0x1020, WATCHDOG, WatchdogTimer, unknown_exception)
diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8867596d35adc8197f07bb04971c16aa8f6485a2..8e17c8642b2f549e58a0c0121b855e49b6ce44f7 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -404,7 +404,7 @@ interrupt_base:
 	EXCEPTION(0x3100, FIT, FixedIntervalTimer, unknown_exception)
 
 	/* Watchdog Timer Interrupt */
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 	CRITICAL_EXCEPTION(0x3200, WATCHDOG, WatchdogTimer, WatchdogException)
 #else
 	CRITICAL_EXCEPTION(0x3200, WATCHDOG, WatchdogTimer, unknown_exception)
diff --git a/arch/powerpc/kernel/traps.c b/arch/powerpc/kernel/traps.c
index 3a8f5416e3f6e1edbb654a763dc82060682549ae..bc780c7c198d8541a9fffc4158b142082dc3a71e 100644
--- a/arch/powerpc/kernel/traps.c
+++ b/arch/powerpc/kernel/traps.c
@@ -2240,7 +2240,7 @@ void __noreturn unrecoverable_exception(struct pt_regs *regs)
 		;
 }
 
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 DEFINE_INTERRUPT_HANDLER_NMI(WatchdogException)
 {
 	printk (KERN_EMERG "PowerPC Book-E Watchdog Exception\n");
diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
index bda86a076f7217e785c566d3f625fa41f86c650c..46cedbfe5268e5e62f91c1c6e2d923e29510061b 100644
--- a/arch/powerpc/kvm/booke.c
+++ b/arch/powerpc/kvm/booke.c
@@ -960,7 +960,7 @@ static void kvmppc_restart_interrupt(struct kvm_vcpu *vcpu,
 		break;
 	case BOOKE_INTERRUPT_WATCHDOG:
 		kvmppc_fill_pt_regs(&regs);
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 		WatchdogException(&regs);
 #else
 		unknown_exception(&regs);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

