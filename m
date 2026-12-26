Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245468;
	b=J65khu1IrZe3Us/Q4DGxj5coCE+1NwCgByTAhOgT1rFECoCMeRoOOL6wm/KEmufeE3Ty
	 7ifBnUgv/RFIwFisl1A28gUrgygtyagBVmPSIVH+EqfCwRYy0HukOulKms4miZXvd95Hg
	 h2AoEpWzBwNz0XWRK6YLdQWqhWXntgeewIUFZTpV3k5G8LGw07RhHB4HHzupCx4gx5fKo
	 zh3z4hSjtkV9NDAw1MgYciqA8BELUVH87TvxgKKDiYGYC/ZnVn/564voktTl1SJo1Ie6r
	 ZUCRKq6xMKaRkc4oodxeRpzOl2C+8Vq8crUUt0hvpAsznG8NfpXV/JLuAIl3oJjJRWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NWyA1cwEqtxuB0DuU404HOCevnw7mtSevytZ4nXjNnk=;
	b=w4qFGCdyig/LcM3gKRc0AzGlqgZf2wrarIrXmwmI50PP3qd3l0tz8Yu54chlEaso/lIC
	 rKAVrUdJnXPcBGSRnLc8fFG7i6WEV+MAdnMxOCirejINMWCubpRnnjbCy5O78Uy2BvViU
	 Wi4aNz6HLNv/8nK614gFgCdcDOpocEpJ7ulzVCZZVEbCw0HVT/v3xwlWjBlXLscp4I4QG
	 x8k3I5CwW1MWDR33MXimuszmkOH69/yMx+TzRhqbIrV90Y+YV92QkoMJmXJs73RXZ2Ba8
	 qI5X6WVxUGZ1teSLPQVrbsMEf9kIC6Hv4eqC3tGM0lwaZs9y4S8C71xHCwt/awyR7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7XBuW6P;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA882606A320
	for <linux-rt-users@vger.kernel.org>; Sat, 26 Dec 2026 00:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA882606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7XBuW6P
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5a77c202aso2616182e87.0
        for <linux-rt-users@vger.kernel.org>; Fri, 25 Dec 2026 16:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245466; x=1798850266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NWyA1cwEqtxuB0DuU404HOCevnw7mtSevytZ4nXjNnk=;
        b=b7XBuW6PDsydmsoH74sdTjqIUj4/8UhBzzs20OlSJz6EPGjTUpaAlX4U9Qu4lMLsNZ
         x4iCUfmPsAAI4jQT3CalE+2BEYhZnmxDczU3VB7ZVYORFTnxqfVkBPTq3ggEetGceon3
         63DizaSRTeo+cYLio6yucX5MHSfGplV1VSGE1ZVEixovHv4G0XQ7Jrl6bdQdNvhTqSfZ
         5VqG+io0c7ukzc/qdO0c/0CpkH3UyNFWcYO+SfdnAqlQMjEnAwH3gzlEsPerGdsZdWwI
         J1OUHm4yBDCqO7gXbEmMMLOkcbnDJ7GEDIjBMVbksNE8a+3gn45Tx2WeUSUYmeyr9Y3d
         8zCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245466; x=1798850266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NWyA1cwEqtxuB0DuU404HOCevnw7mtSevytZ4nXjNnk=;
        b=I690UqBEZsMc12Vtiwkfeo2mS1lT8+pW5exlsoJul2FCYF2atfq9AGaAcEUg9Q2URy
         a2yU4cKs+J17/52UWNczzZHlGJp+mAYTQI3+6gMglyFQw/B/uerBKRp9Sd23n5wxpE1x
         u6xnGH2z5O1/jvKleSUzLptzRllaYiNwTNbQ9/EC59+ZlP25tRWbYIj6mc5KRXWECUhg
         C5tSq59wp/Ofdw0pQJiGLby5TSTHekLquoEjT9/Pq5IBIrz406vBqONw/0kXpUR/8cbB
         tLY94otu1mhoT/e6fuOSAnzB+/p/sxoPJTAYK78/AN6ojZgz2bSNmL0ShUqEG5gE82z7
         yOfQ==
X-Gm-Message-State: AB4q+uHN8bLy/An8HALAPrbR3ETe6WosEqFqctISrNUtHQ45mffDxzEZ
	SncYuAHrYiEHO+GxRJ4m/MGa5mE7fWgSiHuJ7KIPFwMxlA6Rj2W+fz9j
X-Gm-Gg: AZFdTZez80IP+11viERiSo702vVE3Q1v9ig7/v6jj9KB62ZTDhqZtyxebmqjQtZcO9Q
	ZEHNgiWtu5ojNvVwQwEpTiRqYN2HPiUstfXykP1xQRnHWapwqh+glqm0M+mGi2gGAKsChuXkWuW
	TyWYPMuGtKrnkC0AIlOvfS104lcqRsWt7RyknHSF8JdXNg9J83+T/KOyGvs03Sl9Q3T5+ECRnip
	LfmeHuiSMcDk1Y/H5ozakwOs5F3OALnSYaqmnS7OPzCqOKyTAAJsEgyFtYMu0YmLZL7zA2vJIz9
	SOy5QZvQf9dfnCa0cbqn1TxMhQBf6BhzEsrmhsbrXNffSC612dDnNoTBRusKz7PQSpK63pqKEc0
	NdBYHlIVKvhdES94M0LQRXb/9OlyAzRkiBfJiTZiO+b7LkH+Hk0edroIXeQ7CKxi/Kj5S2hhl0F
	QZ0WNSt0JUh8vd4TL5btPkTRBMt1FTlP7KDdM0kiUeh+h76+qwaADjUCTNHyNCMWlZl/1/DOPm9
	X7RwGdfu+65+COU2ITxDfoN9OCxITsslpQnvm5C78BjxYma5tHbHfAYjHXZDdgjKApnEO5SqAAD
	tWHqilDWWq4qZ1DF0RyZbXVEo36UbZkdVsrJgJuNzSWTHetq3kfU7QudkexRlbhMu+v1x3mGEa4
	8rUkigbqTqSyAaqnMjXTGoHb0ABU70yiv+8vcBlxjjXaohhKSIn4ujE9zZhD7Lu+51T0zTgNYY0
	qUhsVUONAvrViKU52J
X-Received: by 2002:a05:6512:33c8:b0:5c5:52d9:e36b with SMTP id 2adb3069b0e04-5c5a3ae57c7mr2912687e87.3.1798245465874;
        Fri, 25 Dec 2026 16:37:45 -0800 (PST)
Received: from localhost.localdomain ([176.8.6.197])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d1c4aea6sm1022782e87.37.2026.12.25.16.37.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 16:37:45 -0800 (PST)
From: Yaroslav Hryhorenko <yarik13371337@gmail.com>
To: John Kacur <jkacur@redhat.com>,
	Clark Williams <williams@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: [PATCH 1/3] pip_stress: Pass -1 as the fd of the anonymous mapping
Date: Sat, 26 Dec 2026 02:37:42 +0200
Message-ID: <20261226003744.60649-2-yarik13371337@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226003744.60649-1-yarik13371337@gmail.com>
References: <20261226003744.60649-1-yarik13371337@gmail.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mmap_page() maps MAP_ANONYMOUS memory with fd 0. Linux ignores the fd
there, but some implementations require -1, and mmap(2) asks portable
programs to pass it. On QNX 8.0 the call fails with EINVAL.

No change in behaviour on Linux.

Assisted-by: Claude:claude-sonnet-5-5
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yaroslav Hryhorenko <yarik13371337@gmail.com>
---
 src/pi_tests/pip_stress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/pi_tests/pip_stress.c b/src/pi_tests/pip_stress.c
index 9bd225f..9c4c28d 100644
--- a/src/pi_tests/pip_stress.c
+++ b/src/pi_tests/pip_stress.c
@@ -244,7 +244,7 @@ void *mmap_page(void)
 	void *mptr;
 	long pgsize = sysconf(_SC_PAGE_SIZE);
 
-	mptr = mmap(NULL, pgsize, PROTRW, MMAP_FLAGS, 0, 0);
+	mptr = mmap(NULL, pgsize, PROTRW, MMAP_FLAGS, -1, 0);
 	if (mptr == MAP_FAILED) {
 		perror("In function mmap_page - mmap");
 		exit(1);

base-commit: 62da2befac98f811af8e56f2b7992fb09faa33d6
-- 
2.54.0 (Apple Git-157)

