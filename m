Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210458;
	b=zEEa2BihVR0vgSAOlcKQgn6sT+3pmksT6WHYn4wxBelakoYMpBiwBSRcdPM4aCu9xDc5
	 yNf9O9+J6yIBCM2jUY6L0eEisZZ1xhMB6ViCYJveWs6aHcTJF6HeZxuyohTNNFPYup7IF
	 mcGM30/e/lhZKMyHSID9Kmx6eUjXNzodmPV/wZ7ONDepD0AjoM5ikbiyhxFFHR8GqqtpH
	 kZeIjVcPBFclvaecM8ZcUlCo7lQU92rjJGAja/Y9zdlFHLRl4Mt7UiRpAUG7N3Y6TUXN+
	 Zd8Ny8SrR7MlW2i2Mbpkf4KLfcuGr9KN/FjvL87OxuZyMjiEb/M5Hjr4FKsLIoArZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210458;
	h=DMARC-Filter:DKIM-Signature:Received:References:In-Reply-To:X-Mailer:
	 X-Lms-Return-Path:Message-Id:Cc:Subject:Date:Mime-Version:
	 Content-Type:To:Content-Transfer-Encoding:X-Original-From:From;
	bh=mtwwajPpqg/zxcqtDguf1Ns1Knn2F2De5uB/L6qRdD4=;
	b=siAc6x1n/iYxbuOFu8F0Xi4pG8RgLfw6ZkhVZRqHwd2+Qf403jy0/v0H/KkT8+CTPVRS
	 ZJw3APBpihxMWLto/QO2Ao5iw808QMYKqx+GuH7eHUfoZCzf4rio4m204wYgpR6gOKK+a
	 aHAkkdN/FyvESmHeYn5WNibO5ywvg+JTndbW71VyhXCeaY3NyQ/JfI4FNwKO2X+8sINSg
	 sWxyBTM+gP+MI1vf2LZv33DjnlhsYVUMJOeOXfdvl3SK7ey/Mkg59Dwcf4VWDTkdIper7
	 WwM6OgEduEiR51PA908+KbDy8/sKL5ZIyAAJG5bB+xKmIrfHPelCDCB+ij841Q3gCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=cbhwNIXa;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5738A606A69A
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 11:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5738A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=cbhwNIXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210453;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=mtwwajPpqg/zxcqtDguf1Ns1Knn2F2De5uB/L6qRdD4=;
 b=cbhwNIXaZ7mtFYsJ18THCDYCTibJYnDMD1ZEiw7ybumqnM2iWcNwO8EygETJv1xHlYqlwV
 AfVygErD+7J4QhBy72Q8yE3zYloB1byzdpWdv7sOw0l8pLoYDeiyAHAmd3dgKDJwXCKPa/
 kx+Ow88OMatnrtz7ZqED6FU8DrF44Gof294sdD5e/QmIy16V5tAZZoDKNL8xeERHL+TKgF
 oJuNUCbLdSTbC7xEiLuRDB0pi5XxcPzPnv6dGFHvscG95G1pXiIeJv7WbqtnPLIlcOu2Ul
 rFZMbUfPtwR9V5VmImwpciL9QVTvra2tG4LUiitgPhp/PTwqsvBgOLd+RQKiVA==
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:49 +0800
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
X-Mailer: b4 0.17-dev-ce4c1
X-Lms-Return-Path: <lba+26b0fff13+888c2c+vger.kernel.org+rongrong@oss.cipunited.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-4-4f98cc1fa3ec@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
Subject: [PATCH v4 4/7] MIPS: Loongson64: dts: ls7a-pch: Add miscellaneous clock node
Date: Wed, 02 Dec 2026 19:19:55 +0800
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
From: "Rong Zhang" <rongrong@oss.cipunited.com>

The Loongson-7A has an internal clock source for miscellaneous
peripherals. The clock source is nonconfigurable and has a fixed 50MHz
clock frequency.

Add a 50MHz fixed-clock node with label "pch_misc_clk" to represent it.

Reviewed-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
Changes in v4:
- Move `compatible' on top (thanks Yao Zi)
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index 1a0484fa2a96..1369f4f65a93 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -1,6 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0
 
 / {
+	pch_misc_clk: clock-50000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+	};
+
 	pch: bus@10000000 {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.55.0
