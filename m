Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853488;
	b=dU3iD5l/IjfX5GEwNwWrAIf7DQrhpMqVoggPuHtQqtF17FSXd0FBPTE/RlmIVlixScCw
	 lklw6nYplM2OJZwBb2lR2rSksh6sC2FSbVaizBGL4V5yvI//hvZHKQYuBCl1+z3TJFTth
	 xI3IEIhvrMZjxI8pyCa7RRmBBXOQcTSLYfaM6LBXmksOq/pVdJKzKibu8DErSsHK0/Eoj
	 D/haU2jktvBuYxHBCE+ithfqt8fV9vY2rbf2PnF+6jWrSCTSL985WZ3OXkMXGP12vtOLj
	 iCcKZksz+r/dzOKXC7swaXT8WS0iJsfwl5a4CDp0raRSlKUvFXnn/tIpzWVWfaba9ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XR8TnTIzld/OpHPSjMaFvCHPmSxJZmUaNTMCGREq4ec=;
	b=e+wzwxyzlwlJbfl7bB5V0m2AN4v1oPcyQlmIldsrMChW1xjo5IIVHIB7zLHc+49WkRsH
	 MADgGEIzKE96fRue9mhR7fJkszA1cM+98zNJI0k9w8F+6HdLNllyAMnFwGzs1KY2Hn1Q9
	 FVj8RHtgJkKXssCl43YgD/bJxY9AVgOvPcXnc6SSZWwbYlbOximrhcnSuSms4mSd/lL9s
	 sDoql0W0htBT/PSZQ1mQ1zJk1sSy1K1oKzvlB4o5t2c3zs+824eArqjDwUzKt6rtk6hZg
	 RsFwRHKo2LHIDVQbdkHBiWCXow9xuPBZJu8/X9iVxZYlSg5SzqccNZnsTOrBTPkGNkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGLAXUQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16719606A31A
	for <linux-watchdog@vger.kernel.org>; Wed,  9 Dec 2026 21:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGLAXUQI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796853487;
	b=HjP7ay1rzk5YgbRwuAPCye8SKIYw1vBWppre9espiKi2WmOPq2kWI6breAoxtKa26LWu
	 kreMZKXWRATnY5KUYd7Fdbdn0ODAo6smFGqw0d/yYQseKmou98GMzsbcepiC/s6of7h69
	 P2/zI6sNWsnHzwKbGUluUw91dwFGGf8vWRVz306gwwGKRuaDRXWOBgCt6zViuomwaGESK
	 xlNVDL+0hwWozwc6cYVdo+Yx89yovbupUQyVk0FWp8tAK1jeDfpYKOXrQ2X2u/frzk87O
	 JCo+FQc16mL0XX+7PxkwRlWIpAxdJLCVYIjc1d1W723xXH2PpRKCamyW/e8+dz0IGpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796853487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XR8TnTIzld/OpHPSjMaFvCHPmSxJZmUaNTMCGREq4ec=;
	b=ne/m90duM9IXwssRHQqoBxPHAwewx3P6MOn2XULFVmj/rEFb2G9sllXxYvYVphaqRTGv
	 2OZX6754ipUMEBxgl5V3y4PlsKwu9r0BDRnCifjn/dPLYiB+8/zG5AO7s9YTKYdJqnQrn
	 trgF6icxqdnvWdKTnf6I5h7oYoBh4Ji50qX2X8AKxT/9jube5Td1m3bJfEpjPylFL8I7n
	 vyE6PUqXFxUZ4SvrOhL34vBN5eXJhA+Zn7P9VvVwucPbgqJp1MhjTuWAjKWFlDuKEtP/G
	 bpysmtr4iaTIENiV/xIL6mNyJIsMbWu47Qi2rax8GsZLN0Zwg7aErdbistfB8tyTJNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2837F1F0092B;
	Wed,  9 Dec 2026 21:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853487;
	bh=XR8TnTIzld/OpHPSjMaFvCHPmSxJZmUaNTMCGREq4ec=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mGLAXUQI41cgElud3hS6HimaumYFaT6ho4wKDsURxhxQvnr/DHoUAzcsBu4S+N6Vd
	 HhSDGoeUZ7IwDC+Zq3uuN81yCCT3qddEJtBj+3Ch/oEo7pwS7EsryhDQ2up3/fcPtp
	 3dc6BqDpJhJsWS5RvAmPmcsx3giLfn3a8Ttb7ElwDxjHerOM27NgFv5cHE7uNo5ebZ
	 UvLF5OfTTGDshuXX+0EWS6pYfkLwZRc0A8YLy8zaGO6WaUbEsM88IzkFH9HpIMtXTc
	 Jy4VUOvebDIzyjMb5QrRq+kiifmJf0aUghO0a8D65cUnYzmynanXXijEhWGnA6Ly3h
	 jgkmz4LVodUZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91B4551C01;
	Wed,  9 Dec 2026 21:58:06 +0000 (UTC)
From: Adam Banko via B4 Relay <devnull+banko.adam.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 22:58:06 +0100
Subject: [PATCH] watchdog: sp5100_tco: Enable the timer on HP t630 Thin
 Client
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-sp5100-t630-quirk-v1-1-0b1c8c0ae13c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ5EQBBA0atIrVVS3R3CXEUs6CmUSTBdiETcX
 c9YvsX/JygHYYVXckLgXVTmKcKkCfihmXpGeUeDJZsbSyXqkhkiXHNH+N0kfNBnjTNMRUuuhNg
 tgTs5/s+qfqxbO7JffyO4rhu3A5yWdQAAAA==
X-Change-ID: 20261209-sp5100-t630-quirk-c5a31e08b039
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org, Adam Banko <banko.adam@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796853486; l=5195;
 i=banko.adam@gmail.com; s=20261209; h=from:subject:message-id;
 bh=8VeQqxq1CFDmqfmqtu69VQw1OthqbKmm/lj3NKdlnYM=;
 b=JcHMYAQpWWxXwvvYZmPKTIMSey9LF8vhVrBSzq6o0pLjDt+UiVpGfewoM5Fii8oSy0mDEUCDf
 kjMnQyPSBFSCoVMmK3ew8h/p6Fyrc3CeBXivm54/Gfr5Ks56WeVDpLh
X-Developer-Key: i=banko.adam@gmail.com; a=ed25519;
 pk=yJs7lICycfZgsiVNABHlhKCrBHYSd1LwBHE2a03G9G8=
X-Endpoint-Received: by B4 Relay for banko.adam@gmail.com/20261209 with
 auth_id=1817
X-Original-From: Adam Banko <banko.adam@gmail.com>
Reply-To: banko.adam@gmail.com
Content-Transfer-Encoding: 7bit

From: Adam Banko <banko.adam@gmail.com>

On the HP t630 Thin Client (AMD GX-420GI, family 15h model 60h, FCH
SMBus controller 1022:790b rev 0x4a, BIOS M40 v01.17), the firmware
leaves EFCH_PM_DECODEEN_WDT_TMREN (PMx00 bit 7) clear. The driver then
uses the ACPI MMIO alias at 0xfed80b00, finds the WatchdogDisable bit
set in the control register (WDTx00 = 0x00000008) and fails to probe
with "Watchdog hardware is disabled".

As on the newer FCH handled by the efch_mmio path, this bit does more
than enable decoding of EFCH_PM_WDT_ADDR: it also starts the timer.
Setting it on this system (PMx00 0x77 -> 0xf7) clears WatchdogDisable
(WDTx00 = 0x00000000), and the driver then probes and works. The
documented enable is not enough: WatchDogOptions (PMx00[27:26]) is
already 00b in the firmware state and the driver rewrites it, yet
WatchdogDisable stays set through a full probe; only bit 7 clears it.
The BKDG for family 15h models 60h-6fh (50742) documents the bit only as
the decode enable for 0xfeb00000.

Setting the bit does not make EFCH_PM_WDT_ADDR usable on this system.
The firmware assigns the register BAR of the integrated GPU (00:01.0,
Wani [1002:9874]) to the same address, and the GPU, not the watchdog,
answers there: with the bit set, reads of 0xfeb00000 and 0xfeb00004
return constant values while the watchdog counts down.

  Memory at feb00000 (32-bit, non-prefetchable) [size=256K]

Add a DMI quirk for this system. When it matches and the ACPI MMIO alias
is enabled (EFCH_PM_ISACONTROL_MMIOEN), set the bit if the firmware left
it clear, and use only the alias. Read ISACONTROL before DECODEEN so
that the alias address is known first. Other efch systems keep the
current behaviour.

Tested on an HP t630:

- Probe with the firmware state: "Enabling watchdog timer", then "Using
  0xfed80b00 for watchdog MMIO address", /dev/watchdog0 works.
- Unload and reload: the bit is already set, the reload uses the alias
  again.
- echo c > /proc/sysrq-trigger with kernel.panic=0: the system resets,
  bootstatus reports WDIOF_CARDRESET after the reboot.
- With the bit set, amdgpu binds (register mmio base 0xFEB00000) and
  initializes without errors, the watchdog keeps running, and the crash
  test above still resets the system.

Link: https://lore.kernel.org/linux-watchdog/CADzV645QcOFzH7Nub9aSatxkM7No5vxf5r40EWGP4F+OpGqyPw@mail.gmail.com/
Signed-off-by: Adam Banko <banko.adam@gmail.com>
---
This patch was developed with help from Claude Opus 5.5 and Fable 5.2
(Anthropic): they did the analysis, drafted the code and this message,
and ran the tests on my t630; I reviewed every line. The driver was
built and tested as an out-of-tree module against 6.18.66, with a
one-line compatibility shim for devm_kzalloc_obj(); the tested source is
identical to this patch. It also builds cleanly in the watchdog-next
tree with W=1.
---
 drivers/watchdog/sp5100_tco.c | 36 ++++++++++++++++++++++++++++++++----
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/watchdog/sp5100_tco.c b/drivers/watchdog/sp5100_tco.c
index 96ff3c5d1..88f38a3e4 100644
--- a/drivers/watchdog/sp5100_tco.c
+++ b/drivers/watchdog/sp5100_tco.c
@@ -271,6 +271,24 @@ static bool sp5100_tco_allow_unreserved_mmio(struct sp5100_tco *tco,
 	       dmi_check_system(sp5100_tco_unreserved_mmio_dmi);
 }
 
+/*
+ * The HP t630 Thin Client firmware leaves EFCH_PM_DECODEEN_WDT_TMREN clear,
+ * so the watchdog reports itself disabled. As on later EFCH versions, this
+ * bit both enables decoding of EFCH_PM_WDT_ADDR and starts the timer.
+ * The firmware also places the integrated GPU's register BAR at
+ * EFCH_PM_WDT_ADDR, so on this system set the bit, but access the
+ * watchdog only through its ACPI MMIO alias.
+ */
+static const struct dmi_system_id sp5100_tco_efch_alias_only_dmi[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP t630 Thin Client"),
+		},
+	},
+	{}
+};
+
 static u32 sp5100_tco_request_region(struct device *dev,
 				     u32 mmio_addr,
 				     const char *dev_name)
@@ -527,14 +545,24 @@ static int sp5100_tco_setupdevice(struct device *dev,
 		break;
 	case efch:
 		dev_name = SB800_DEVNAME;
-		val = sp5100_tco_read_pm_reg8(EFCH_PM_DECODEEN);
-		if (val & EFCH_PM_DECODEEN_WDT_TMREN)
-			mmio_addr = EFCH_PM_WDT_ADDR;
-
 		val = sp5100_tco_read_pm_reg8(EFCH_PM_ISACONTROL);
 		if (val & EFCH_PM_ISACONTROL_MMIOEN)
 			alt_mmio_addr = EFCH_PM_ACPI_MMIO_ADDR +
 				EFCH_PM_ACPI_MMIO_WDT_OFFSET;
+
+		val = sp5100_tco_read_pm_reg8(EFCH_PM_DECODEEN);
+		if (dmi_check_system(sp5100_tco_efch_alias_only_dmi)) {
+			if (alt_mmio_addr &&
+			    !(val & EFCH_PM_DECODEEN_WDT_TMREN)) {
+				dev_info(dev, "Enabling watchdog timer\n");
+				sp5100_tco_update_pm_reg8(EFCH_PM_DECODEEN, 0xff,
+							  EFCH_PM_DECODEEN_WDT_TMREN);
+			}
+			break;
+		}
+
+		if (val & EFCH_PM_DECODEEN_WDT_TMREN)
+			mmio_addr = EFCH_PM_WDT_ADDR;
 		break;
 	default:
 		return -ENODEV;

---
base-commit: f6e631428189341348f5607f640675ad37245a63
change-id: 20261209-sp5100-t630-quirk-c5a31e08b039

Best regards,
--  
Adam Banko <banko.adam@gmail.com>


