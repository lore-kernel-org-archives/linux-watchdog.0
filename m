Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210451;
	b=BKVv4gpAkP68jcn6ySyHvfx8ohvwIIIdt8FxmBzZdLn+dN3god3PfGBhUQU0m5Fw4Ydb
	 ZmQdhx1AXwLq/zFLmSnwAmICsNDK/tFB225YBcjVULhnbKnEgEftxt8A6TREolKTE0iUc
	 vM/r6KNPcsKcrHztNDVz+b0SLb4bB91IN5sppUpjke3xAWYdZ428S4e964TRPVu450OjO
	 KwjXne/C/IXh/VQcwRp+WoaU7mBsBPqujeufidRxQ+DXlSLkwEzlznaDXqlUWtBFgrw6t
	 FVEsLbfjhCtM5gU8f1ES56w1CQWcEJorIzy6+Jja/834JjhsBU6paLguqHi7/k4bSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210451;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:Mime-Version:
	 X-Lms-Return-Path:In-Reply-To:Cc:From:Received:
	 Content-Transfer-Encoding:To:X-Mailer:References:X-Original-From:
	 Content-Type:Subject;
	bh=VMdenQr9IZWAxshzwA9HVckJqtXVvhwVQuGES233IgU=;
	b=JMZjS1E5vHTm5ztgyQPS3f5qiQtpo8XjIIvEshpfhu54UOX822enje7ZEAgzY2hadv91
	 gR6BG88vTBikWkw4k37fiQEJj5rU/so7sp8vgfbA8mv4r1Dmt09G4zvm201cv8a1i67iT
	 prOBMY35PLAfajGzLUDRSkm+lCmFhoUX2t8H7D3Ll0QfSBr75re6KiW5ABSePOHlRupvN
	 pQE/hY8B44OaJDs2NtkwOm27Cen1rWMYtMXTh9R42MRTQ6daYTseQTUjxHgvAseGeNwI3
	 9BUQFCFq7amLitA07Fq6EdnrGnPgvHVScqqqscF0acz+2NtR0zojf6gwl6QWoSZYebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=2AYlshOW;
	arc=none smtp.remote-ip=209.127.231.20
Received: from va-2-20.ptr.blmpb.com (va-2-20.ptr.blmpb.com [209.127.231.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1A8606A325
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 11:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=2AYlshOW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210445;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=VMdenQr9IZWAxshzwA9HVckJqtXVvhwVQuGES233IgU=;
 b=2AYlshOWL5SWV7veCLQroTcePQfZ5Xmv415D/HkFgGe6/mqenQvR/k2r3NJofv6n/jLl6A
 eXb8mrCRRFbYkkpX9B56sjPQnBHeV0bkqmRDNAkg4h762QP9PX5feS5i/xl4xLluqInODX
 hvzoQRP9nwzSRjuZnk8ssRjhWjmZIAc5HOwjBfBmGZcNN3iqGk149T8GkKoGAv6D31B0WF
 1sGkuSEarxnEIXPACSOa9J9LtD9/JWfvgFkZx4ciILNfAcN2aVMYkONbDYxO0jZcOmA3Os
 PKOtDwcvgAZ6RSfrsQJEbxdofAaHIJzscFmJVGUUkPdkBWyByYKspCRMY33DGw==
Date: Wed, 02 Dec 2026 19:19:52 +0800
Message-Id: <20261202-mips-ls7a-wdt-v4-1-4f98cc1fa3ec@oss.cipunited.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0fff0b+f5018c+vger.kernel.org+rongrong@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:43 +0800
Content-Transfer-Encoding: 7bit
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
X-Mailer: b4 0.17-dev-ce4c1
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v4 1/7] MIPS: Loongson64: env: Don't warn if UART has clocks node when fixing up FDT

A UART with clocks node cannot (and doesn't need to) be fixed up.

The fixup is solely for the case in which the UART use a dedicated clock
source on board (say, a crystal oscillator). IOW, when a UART has a
valid clocks node, it should use an internal clock source that is either
nonconfigurable by the board manufacturer, or retrievable by software.

When fixing up FDT using UART information from LEFI, don't warn if a
UART has a valid clocks node.

Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
Currently no Loongson64 platform has such UART nodes, so this is not a
fix. Later changes will convert some nodes and depends on this.
---
 arch/mips/loongson64/env.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/loongson64/env.c b/arch/mips/loongson64/env.c
index 7abcca7ab4ed..8135d50c777e 100644
--- a/arch/mips/loongson64/env.c
+++ b/arch/mips/loongson64/env.c
@@ -73,6 +73,12 @@ static int __init lefi_fixup_fdt_serial(void *fdt, u64 uart_addr, u32 uart_clk)
 		if (!reg || len <= 8 || fdt64_ld(reg) != uart_addr)
 			continue;
 
+		if (fdt_getprop(fdt, node, "clocks", &len) && len >= 4) {
+			/* The UART cannot (and doesn't need to) be fixed up. */
+			pr_devel("UART 0x%llx has clocks property\n", uart_addr);
+			return 0;
+		}
+
 		clk = fdt_getprop_w(fdt, node, "clock-frequency", &len);
 		if (!clk) {
 			pr_warn("UART 0x%llx misses clock-frequency property\n",

-- 
2.55.0
