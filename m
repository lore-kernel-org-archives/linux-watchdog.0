Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236558;
	b=d5wnTR/DFoOcJhiAQ+g+YB4zvzkGvwQyUOZCvh+7Y7IxIaxF8EDC8vy2+pZKhg7sYrXq
	 qHsHgTa5Mr2FeevABL4jDne6127WjxIw2OWdylwzpx7UqXWCh3Suo8ooP/j/tg0ovNaIM
	 PNWnVKE04N68hycjmH8ykuA4vERTBvalNdMZB22YVkAoWqM79J1LrzyiCq4mz723X6xl4
	 /cJS52Qvkg8Yq3kdsFw7qQIjJUzKduSG418P9J7zS34sZ+Xe+HT7wBXHQ97SmN1TgbL5e
	 jhD3cKZQt/nNMT6dRbDEXRN75u2wfBLmZUC93kW+I9SL9toY4LqGkyhIc/FGyWeSZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236558;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=70Z8aWAWj57qACwOPuMLcUQC05w709H3l/eZkW/lwFY=;
	b=kaCDoRml8g3ubyfiAydQ37dU2w+ofDusXdyxEMzZHLk0QF7ee+mMgQs+/I9X6wOYR5wd
	 TmV9IDWk9ETePyGbnf4msVi8jyK9obQrjJ0imMMPWkolYmoHS2oxqwRGBpKJRR+m6ff2r
	 T31N+k8ivbZykj+SyzaUlumm0UsHEgSRljLtaj7NM7co5WcGvAyQ4np76fsxi/ZMeYpAZ
	 jfeSM0cbhPncWJabVUVAdYWevXO+hwJJaJkiDG4Vg4adXvqK9IGwJS8JIfp4U/hJBIEtU
	 4KPxpurAx1NysCnVs61gibl31tWkjOdmhK2GXv3nfb90zAFeV5fi/F89sgq6oR+1a9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=B4Puuyei;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A0606A68F;
	Mon, 14 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39A0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=B4Puuyei
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236547; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=70Z8aWAWj57qACwOPuMLcUQC05w709H3l/eZkW/lwFY=;
	b=B4PuuyeiLHS7fTKCSGa6QZrfEN47AQ1wGoiweQmIm73CIghBPpnFygyUUM/3ud13orOGF8wLkbtQTdaJda1npNAbKuNqKpoRZx0SuJpR2EpjAIlgEJW8FWHcpPt8A3pUpL1PSN/naqTPXWiJRPamVT5XKlOnv4cKVxw3XvDrtvE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2823525|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0212907-0.00247766-0.976232;FP=3448586025185766858|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kNLWBDk_1797236546;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNLWBDk_1797236546 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:27 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: pika: validate the heartbeat from WDIOC_SETTIMEOUT
Date: Mon, 14 Dec 2026 16:22:26 +0800
Message-ID: <20261214082226.52537-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
References: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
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

On Fri, Dec 11, 2026 at 06:16:58PM +0800, Guenter Roeck wrote:
> Old driver not using watchdog subsystem. As I have mentioned
> several times before, I will only apply patches fixing problems
> in such drivers if they are severe and if they are observed
> with real hardware.
>
> NACK.

Understood.  The patch is withdrawn.  Thanks for taking the time to
look at it.
