Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028759;
	b=HDLSXxOkk6pFokdDhRP7Iv4Z77j+/ObDzZIbCBe9mI6y9B4Iul7SjZV7DgFVLI1l0+hr
	 KtoMcS35ewIUc+anSRk0IN5hFuLe84zvDdZmNIY348O+ikimi+ryIAYqtGdANOiCdVP5x
	 lDIElc3caYygrGIwx6xdXc5iP0ScLKcj0r53PcUP04grY+oUtH3RvtZh92mNAo99l0ck0
	 voSRGrpPSYjlUs+jj18RrL+Dfy6B0FLJuJt0ai1MIXR6oIjtD8N9TjpurHtFBk5tQZCrW
	 hZSH2vWGuuLNgpy7LgiiQUhg1oq0EedQub1fTlRUp7v48EARVKUlE5JZGulVVAkBSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
	b=tAjAW45dOenegRY3IC/u/ZnNSaQ7iJiqqHGH82BGNgEQ+hwjUaUrWcGi5hR4Tdetzghi
	 AjAgkiI5jXlrJVtlEYmFMlVlR56kYm5Y93GmtOg9fNyBmRHEer7Vxo74X5GCDmedUNyhm
	 e+LxQz0q5o21XLE2SS5Tczo+heuCiiOqjkI08X3W3n9IxxlwsXAfPPkLolvJI6IAuetei
	 STjFBZat+/pRxgBfadkEfsexm58xDkrFaw6aVie4Vd+cJLJYB1gtCiztT+GKcCkb28pzc
	 +MNsPRxLPpGlo9vPl/TQmRbTrB4z/MpcUQz/RNPDfVhBATgYX5TSj9toM3OH0csa4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTK1ODi+;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7321606A327
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7321606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTK1ODi+
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so917781a91.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028758; x=1797633558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=gTK1ODi+dEANUf8Pm39OaFzs7zO1fcFUkFnPcH/FzcNYnWg1yDvnDVTxRBebi6gHi+
         QEWEJca6M7ensaz2GJOZzpifyHnl/h9HSDjBTlGwMh7rGMaOD2sNnyuYWrE8EbYouaX+
         IOHtrzw1oMwmZK28fX8BrrG32MKQKgdXj1JtZ1u/vv1a/hmgDNulZmSgn4OBIP3pJeh3
         Y1IZ7ANQxJB4NUFqa1qqEEIPzjTKmv9rWe1XmohmCiQ1pLGVOdRoIlQRlQ/NISvhh/0f
         xdODyQjb+qx8E5j0rzNm6vq9bKlpOX3fWfMJwq566QT1aYPPLy244aCSHcB8LDX4P26i
         ceaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028758; x=1797633558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=0uG/vyE5KaJy4OD/csguoodXiYQ3Fw5CM76m7J5MmX4Y4eJ7Yp1X9cOnSDi3tk37Ns
         yNaO+VmH1bia+2OZARqa/Xs9N6mu9VjIvLsJ1Ruo78C8kxwZPE1KmDvWZKdHCkGzrYlj
         54iU5VcUj/hkpgDSZJEJedy1QLHvcrfvqRGmn++aBOu1Fv4ibgkM5ZrCywCFS3GlfIE1
         nCLXw5sDYOn1+VbNcpOSuxApCKx3flVbgq1kPYS+oSKc7U43tz+j5sQ+zV0LKB4Y8VXz
         xNecptl+M9bjSf8RHbsSx+MNZlj9aO2d6pRVCaItFcgEgjEz7LeCC+bfE6PoUMDmlV3R
         wu1g==
X-Gm-Message-State: AB4q+uHgFMuCmVFtQBo+uPkLg9GPiAngtTyOH8ywqheuok0CG6zNpGZo
	L+U4j1TDX8DXgDaIv++UEvsPcrB8XWWH5Di1O7kj1rvUS+CXjFi2DaVcNR5vWw==
X-Gm-Gg: AZFdTZdNCIMvFLgDoMKJMSSV6d+8qXxImBjHmpj7uUx+UqQMrLWiixaguWOZ2T4Zmbj
	Vmxm2e76nfQY0v7hAfcFbx9eWpazs9ITII85Lrr+qJCDxELhYWK2P5CS6KjBJCWctiDuu0PKuZR
	wdlvarOLYjsUh47v2AwHMvvzUlwiouKvNx0sBScMTM0uM5t2IJY74OvM4zxjk7Eyb602j+w0H3Z
	qQhDtECKg35mEC/FUFlMD9bDuFEfLFNLPjufHk6Q1WfUg8/5InpioUdIBq5KwJIeChcCUzaZrKJ
	aclQkBx7GdWp1JCh9HHdEkNN4wn9fXPObypwU2fMpwPaqNvWfAB1puyrtW2hvtn8JpK6IT7TN9N
	LAg/GIo0E8nCF54sf/NMdTh7ONXwgDgVz7uLAJLnjumowWyWfD5AKRVjpmfoOxCVBX3Xr61eapd
	unRyXk8vAGw3pBGOGeYA37pO5xhKkhADMYceVM7V7r89UDnQ/ch/tqZE7acpvkDEaLUfFo6Xqpw
	WNakou3bD5pOBq/tOV0A/GAlmzQ0JEmn6GttVC/0ofLFWBcNiQVgKV7642Rrt57q4Xlaquxdas0
	T7gYAp+qBokKxbnMUPFBEl/rb4rVgtXZwAyQ5u7v+trdbzEmHpoL1b3p
X-Received: by 2002:a17:90b:2d48:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b8ba1c732bmr3398756a91.7.1797028758058;
        Fri, 11 Dec 2026 14:39:18 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:17 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:38:43 +0800
Message-ID: <20261211223853.1543818-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0

