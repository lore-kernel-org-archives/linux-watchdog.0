Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210461;
	b=jhe5pqhNDemmUPnacNitM2ix0UbsXYzzENJRFqFraTlEqpD+vGR2F1PnQCloi/sUvep0
	 tzKteACbMpU4wkaafuQLMbxlV0njl5aiFin7O4924O4yRYcYIdoGruDEMYo3vyYyX3VQP
	 6lLgclyek8HH79zCyhGtLNZxyzgzJ6gZHTwaUixa9nWqN8uJGo1yqrnCIKBC5/GyMRnIS
	 xRSP6DxkEFxYocsDJcDCSjKv1ew5Wff3lUW3VRzdJ+/B5pzxbAqH+u6XecLUqSdVmwHc3
	 +k61JrdQos12otvupNs8Im84Rhf+0QTnDMAh6XEZFxKfNUkW2j8lTAwIQ6bECL9swxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210461;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Date:X-Mailer:
	 Subject:Mime-Version:X-Original-From:References:Cc:From:Received:
	 X-Lms-Return-Path:To:Message-Id:In-Reply-To:Content-Type;
	bh=dmlWsIfK94l7FBlpTzky13BPux8k7be+bf3sy++HLbg=;
	b=f59jBssETJ1tJnwwXuSFE92Q8gDi58O1zta+DKk0Rk1vpfJ1VtukA9krtxqyoAxPsBXF
	 1gFlVwji4Q10PSncOV/s8T+wWizj9Zmy8VkGHtSmp04id824YrMYiykGSiWd+YKci5s/0
	 l0PH96OvllQXyOf1dTUzZKeN+aXVZ44AcduqqEseUPf/M2lBEkmpypZTTjWQyCWXokWt4
	 Xg/0SJ5vWildaaOAQkpY4MjTyxi5Br6OfMsvzewwAa1Fdo480e3rO2teHOi0pj94gThhP
	 hmLAH/W2OuxY0ADo1KqgVbsMcdqiQqDCwToQQAtG0J11Q6i9sFuNB6tUidhUSPmtBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=GT0FXELv;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0CA60A2618
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 11:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0CA60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=GT0FXELv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210456;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=dmlWsIfK94l7FBlpTzky13BPux8k7be+bf3sy++HLbg=;
 b=GT0FXELvCLWnFtIJGLl/zWQqWZ5pZP/uy9Z0S6mHgpdXlNNVuo5O/6ryYJ9on5/BR60Hpx
 EW7cyq6uYmruwR80yZ4xmV7jcqoN8vAqj2QaAjdq7EINKWMDFOt3uC706gpxKni7iDzzZE
 T8ceK21TKUSMBzvIDwHXeR4mpLfs1wEXbCW141gVpq9KsA4x2u3gGUqX63nwSq1/4pltZX
 czV7NSv5cg1/ZS+sxXf+NaK7d4nCOXhoA/oSUi6cQqU0DUyOvQ5aayskOTsPJDjI8fMCSO
 irVXqeHLd1DfUlDjwgTlt4bl3g1nfp8ipXNl9q2hmk5ISCPt+t6DZCGBmEiYCA==
Content-Transfer-Encoding: 7bit
Date: Wed, 02 Dec 2026 19:19:56 +0800
X-Mailer: b4 0.17-dev-ce4c1
Subject: [PATCH v4 5/7] MIPS: Loongson64: dts: ls7a-pch: Bind UART nodes to miscellaneous clock
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>, 
	"Conor Dooley" <conor@kernel.org>
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:53 +0800
X-Lms-Return-Path: <lba+26b0fff16+e56ec3+vger.kernel.org+rongrong@oss.cipunited.com>
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-5-4f98cc1fa3ec@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Content-Type: text/plain; charset=UTF-8

The Loongson-7A's UART controllers are driven by an internal 50MHz clock
source called miscellaneous clock. The clock is nonconfigurable for
board manufacturer and software.

Therefore, the LS7A UART nodes don't need to be fixed up by
lefi_fixup_fdt_serial(), and can safely use clocks nodes rather than
clock-frequency ones.

Suggested-by: Conor Dooley <conor@kernel.org>
Link: https://msgid.link/20261111-oboe-shack-11c3e3ce0830@spud/
Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index 1369f4f65a93..7e269688743b 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -38,7 +38,7 @@ lpc: interrupt-controller@10002000 {
 		ls7a_uart0: serial@10080000 {
 			compatible = "ns16550a";
 			reg = <0x0 0x10080000 0x0 0x100>;
-			clock-frequency = <50000000>;
+			clocks = <&pch_misc_clk>;
 			interrupt-parent = <&pic>;
 			interrupts = <8 IRQ_TYPE_LEVEL_HIGH>;
 			no-loopback-test;
@@ -48,7 +48,7 @@ ls7a_uart1: serial@10080100 {
 			status = "disabled";
 			compatible = "ns16550a";
 			reg = <0x0 0x10080100 0x0 0x100>;
-			clock-frequency = <50000000>;
+			clocks = <&pch_misc_clk>;
 			interrupt-parent = <&pic>;
 			interrupts = <8 IRQ_TYPE_LEVEL_HIGH>;
 			no-loopback-test;
@@ -58,7 +58,7 @@ ls7a_uart2: serial@10080200 {
 			status = "disabled";
 			compatible = "ns16550a";
 			reg = <0x0 0x10080200 0x0 0x100>;
-			clock-frequency = <50000000>;
+			clocks = <&pch_misc_clk>;
 			interrupt-parent = <&pic>;
 			interrupts = <8 IRQ_TYPE_LEVEL_HIGH>;
 			no-loopback-test;
@@ -68,7 +68,7 @@ ls7a_uart3: serial@10080300 {
 			status = "disabled";
 			compatible = "ns16550a";
 			reg = <0x0 0x10080300 0x0 0x100>;
-			clock-frequency = <50000000>;
+			clocks = <&pch_misc_clk>;
 			interrupt-parent = <&pic>;
 			interrupts = <8 IRQ_TYPE_LEVEL_HIGH>;
 			no-loopback-test;

-- 
2.55.0
