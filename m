Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236569;
	b=nHwfCjvACpevPiRFQfunJOx54S4G4u3T1xqwaCDG6tVSV4LfkbgFRJcy4w+3LUxSx6Rq
	 ibIo8qf2HwwWqWpEb2M0XRIkVyRPOMs6mSsjJaAaA4vPHF11M8h9SXhs4XU9MxowEL6qi
	 3JyPT8Q6gXpE844vzcJ0Huip1PUouT7dZ+Ssayf9BgylO1XpAWzO9aCa1Hdg9g6/orMar
	 sLFB35mc6oyKTUszWzQDO9n7yreehsawVIwzyMFx9hDvKVHsHChIwr4/5lJRkRFFDBAa8
	 0+OGwhBuAydhKRD251o1QYM/j1T9Rro6xkkwBUaiFUg5mzAlWFQ3H495XZnyHzVEkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236569;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3T/AIAA4n4VAlA4jcGeHs4PUoCt6kSelnwcY0vasVU=;
	b=QGMkfl6QsJcENoSMBMzKvwAClkkctys2EK+7vxBkm+A08CIWxOkRQ1xc7oaeeokKU1pB
	 JlBxSAcCGoJR4Ax6OG5OL8y8MHD8gq8d1FIgQawoCQjpI5YZ+25YjrS6xG7KZ903oufU4
	 tg9RFKmfRq5A9H2h0Jt37HYAsJ+jZ+I1nG2Ur5jYgrO4tUWnX/1TwM9PoTgUDsu6iDz0z
	 XYzYR6JMA6qvoLQnaOKhh6ZR6FOtMzwJucrrpOAUC3wYVaOdFUrCWwfUTV8pftCKCSW1K
	 8/CkAbd/xqd/+a5c9RdtGshFthH0kqSWdBVdgD4fhGKppoGHhaDe2+XzrH6FITNvEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iXTXQDB3;
	arc=none smtp.remote-ip=115.124.28.217
Received: from out28-217.mail.aliyun.com (out28-217.mail.aliyun.com [115.124.28.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DA5606A68A;
	Mon, 14 Dec 2026 08:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DA5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iXTXQDB3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236559; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=h3T/AIAA4n4VAlA4jcGeHs4PUoCt6kSelnwcY0vasVU=;
	b=iXTXQDB3/xh9hkpQ9D3QbIPvfOLgUX1reUh0NNacHZEP61AO5hzKt++/h4AUfsRUOfMwM2JOjpgsGK0kuqgZgUIle6Dvf7UChwfWgbVrryo6gzYH8CVDGdu8ZJe3e4PRtIsyN7FRalyY8cZ3+x7+u6iA8tpInzh7UiGkN5sY5eE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.4916202|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.205043-0.00396947-0.790988;FP=2691981297696632773|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kNNvY-M_1797236559;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNNvY-M_1797236559 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:39 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: wdt: bound the heartbeat to the width of the counter
Date: Mon, 14 Dec 2026 16:22:39 +0800
Message-ID: <20261214082239.52880-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101700.1859987-1-zhugl3@xiaopeng.com>
References: <20261211101700.1859987-1-zhugl3@xiaopeng.com>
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

Following your policy for drivers that do not use the watchdog
subsystem, as stated in the reply to the pika patch of the same
series, I am withdrawing this patch as well.  The problem it
addresses was not observed with real hardware.
