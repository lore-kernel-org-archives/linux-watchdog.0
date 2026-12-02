Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210464;
	b=B3FUlLZGr3LBE5HKCf6GzScNAphDtgkJJE5Ghg7bJ4ZZO5nz7dIKGupsSn4ugDT5n9zn
	 /BC8SRTx5SdN2GqNN66wrPHVJVyLrdtdVzTsZzs+PdxqKKMtIaTx4hKIbqahn+kUMfT0N
	 Ws7vN47KThFdCL/Jn8W3mURwMXNs5k37/f3u79JHQKzk1tRKYLo0+MSA1UCmQM9/JoNku
	 yjp642Gr0FhZYp5DnCiyzymDONwZ0meKz+zf8k9I9jgso6NW6qs52MLu7DUk4ngfl+gwe
	 xdSP8xu8PkjurPeeHAPhIggnUBpfN6e1TSCK50vjmC8wCafpn7f167FCxz5w24xFo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210464;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Received:
	 X-Mailer:Content-Type:From:Mime-Version:X-Original-From:References:To:
	 Subject:Date:X-Lms-Return-Path:Cc:Message-Id:In-Reply-To;
	bh=kyzcH7OEm9qH69hTk2g+cM04IIkTQFLrBW0deCIlbzc=;
	b=q7XICwGwRyMUESrh2vBC1dw64hagJ1DTjnGTxjIqtcWXhGUOKZhYlIwCB9kNdwVD+qXs
	 gRatnB7Hdto+ujGJxSo7F37HuFtdyt9A1QotR7a6KgdI3DMxoFXP/VwN/yA94L7EmE9Yb
	 OrQKPBG/AGdBpNeoV3x89OL+4XzVDN8+b3YwUypM65RiTcUcJvS8HLP8IZw6fnTzHuQkF
	 eVlJLyaRynO9Iy8rDuKxo+UnU/N2DSqgCmKsyLA5G20IsVomYDYUvhv7jI4jSkqBKqnWX
	 2p35bAWe/uSjRYq9F+HRppkRBHXE8Ya5hCppgqSLXLl7YAQE2so+B9Ecb8nozQqNRHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=7ILclXt8;
	arc=none smtp.remote-ip=209.127.231.50
Received: from va-2-50.ptr.blmpb.com (va-2-50.ptr.blmpb.com [209.127.231.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF4A606A687
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 11:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF4A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=7ILclXt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210458;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=kyzcH7OEm9qH69hTk2g+cM04IIkTQFLrBW0deCIlbzc=;
 b=7ILclXt8hi33ytOTIWetnJ6oqCgoT6+9CI4RL/6swTwgsjc4QiC/riGxXoGpsWjdUudmib
 /cxsajVejG4QKcTtqhnwXM8u18WlejEjBtROvSMt+OmVNtMYcDbGxWcH17eiHchBFYRSbZ
 GQ28ZtNGQU/8RueI9X5DdeQVk4UWwZKLwojJ3lhSmIhihczJRS69IC43rAi04kFpx+7s3P
 LDZx9s7bBIGVnBwZbWEBQoOBbhSJsk5AwKwLs6oDNRzZ0Xf7j4+GwMqLCyumrnBaE9TaPY
 YVhtg/RKLiJMG1TMZYjEiLSyowm/NYvN/AupwkBXNCndK3fIl89Zs++iWFY9aA==
Content-Transfer-Encoding: 7bit
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:55 +0800
X-Mailer: b4 0.17-dev-ce4c1
Content-Type: text/plain; charset=UTF-8
From: "Rong Zhang" <rongrong@oss.cipunited.com>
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
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Subject: [PATCH v4 6/7] MIPS: Loongson64: dts: ls7a-pch: Add watchdog node
Date: Wed, 02 Dec 2026 19:19:57 +0800
X-Lms-Return-Path: <lba+26b0fff18+6decc6+vger.kernel.org+rongrong@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-6-4f98cc1fa3ec@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>

The Loongson-7A has a watchdog compatible with the one on Loongson
2K0300.

Add a watchdog node with appropriate compatible strings to wire it up.

Tested on Loongson-LS3A4000-7A1000-NUC-SE and Lenovo KaiTian M530Z.

Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index 7e269688743b..4757e8c382e5 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -74,6 +74,12 @@ ls7a_uart3: serial@10080300 {
 			no-loopback-test;
 		};
 
+		watchdog: watchdog@100d0030 {
+			compatible = "loongson,ls7a-wdt", "loongson,ls2k0300-wdt";
+			reg = <0x0 0x100d0030 0x0 0xc>;
+			clocks = <&pch_misc_clk>;
+		};
+
 		rtc0: rtc@100d0100 {
 			compatible = "loongson,ls7a-rtc";
 			reg = <0x0 0x100d0100 0x0 0x78>;

-- 
2.55.0
