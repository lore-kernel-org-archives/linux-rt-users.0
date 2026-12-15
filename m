Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372375;
	b=DpyJcXmnueiZgbAnNgLOUo+KeXMTmK48l0GJptodxuKyzUglaKtcURxo2ZgushOnLy+5
	 E1kEoGG0x74CxkD1LOqR0+LUbnBJtwKOQlDhF2dk/TlWbcNZKrlpY48VKLFWBWFPiRX3h
	 HWcDTELCKGyMSznVuFM8lk4zLauYbDFLXBYf3G0/oaCceOut2N7hYFmMh90vPohGpjt1z
	 3dVS3GyXH/Vm4Xge+f91Oe/GcfgJaa9rU5CZ8/Rl0J6F+zQ85XI5rAQvR7c9uspaJ+2de
	 ZnKAi4V5YC7CIifmL1UgzSofQi1IEcKb3M3m9SgrWEb8ghQSOuZCUyaTnhfhFZ6m2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372375;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/EatAJasXYGTex+9k5DAX7tw8jAGD+gtaR6EhYG9Uk=;
	b=zvTl7m8b0SzJW2QDkSIlu4hMSFZryc0xr5s624Djo+7wS3uGQHwDClp86JDma0CIyHI8
	 RjyfBG9rYEdBn+8Nl/a0xCtIlVGkXbGKBYMKlCNkBPBXxrshM52ZfEsj//mMYPJNvA4J7
	 YWM7Rbxn+KkvDreUGBBrcPI9fTVyJb9R0W2MSKmz7PcHV0uiOsAeLAYayLTG3hxZahTC0
	 tBnpBmifdb0Sb+LmP3DLqI1Agm4JVlcIBFrcXi/2jn5iA2QqEcV6PwWA8HlDLTELT5a0e
	 +Jd9MskTbBb3iwzbYq8hEW2wjWiSGa56HBompXdhVaO1SY1NXDxpuppRbmE9TUJZqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KRrXVeMw;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tgxxeG9E;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E432606A31D
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E432606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KRrXVeMw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tgxxeG9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372373;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N/EatAJasXYGTex+9k5DAX7tw8jAGD+gtaR6EhYG9Uk=;
	b=KRrXVeMwi0fxGD+AYfZf0dlx4cD/RqWcb52LJyyPTSP/ya+geK7HfMI6Xaxg3AsyfHNiqg
	FTbQix8MfLmRsmmNhOrfrhDKcUmI/t5pp3D62ubiLh5lFg6bkTPA1ZB0NtiPja2H3nevK5
	KlswR+AA6iSnKJK461Ho8kGT9+zdqe8=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-306--_STuHJGMPq2wkZEQquN2Q-1; Tue, 15 Dec 2026 22:06:11 +0000
X-MC-Unique: -_STuHJGMPq2wkZEQquN2Q-1
X-Mimecast-MFC-AGG-ID: -_STuHJGMPq2wkZEQquN2Q_1797372370
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a4824d836so2192016eec.1
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372370; x=1797977170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/EatAJasXYGTex+9k5DAX7tw8jAGD+gtaR6EhYG9Uk=;
        b=tgxxeG9EBVSPpYG0JKH/HYpRUSe6Rmh+brE1WDA5092n782wfwqyUHtu98Uk41bCxN
         pnb6sVJKfeD50xIyh1AwCR7/iQiueMGx0fiV4g9ML2L9lEHvF+pzaNSpadkCEve/elS2
         Kr2yzdkZWjjriMJ3AIje2xieDuY5rwSPxU0wgcHidE8Trkp3nTBcDtKxXDb32ZYXn0VY
         UzHFGq25R7xyK7L/p2ij4bIBXd0m1kPr5H6Tr2oonmXzDPFTHh1/oDgBOafw3bA/fqXV
         7nzqbllP4tPprIc1ZUy9mDoaU/Vtu4HgA3Cn2fjm4euaQZcIhEA3YoMr7hQm5BKqnBEa
         kg4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372370; x=1797977170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/EatAJasXYGTex+9k5DAX7tw8jAGD+gtaR6EhYG9Uk=;
        b=jDC00UcwjQa4DFZuVKsRuMe1YZn/vTKeHymVxInTMTut02lsSOMacNO1OLlWxZ0Dfi
         5K5lHLPMxPN+0IsAi0ohyEGrG0OAGEhNbUeM3BTzRkcV4yvuk1uukVdA1fw6lj7Rxsgh
         qtsDcucmDoHdryyaYk7qx/obEIfDLDAhWwNgXnAAM6aOKVaNzVHE+HcZejQw6v2/g60R
         NSckJpxB8aGosvVXOkHuKKoX/I2eP6Y7yhJjs3gwR8OHewmvWrjhlI3x/ltaRfvhof0O
         Cq15C/HaGlDKifW3UK0+pQCq7ShdwXVOpAGnhnwnxOplNTDTnfxRcMfvb7WGFgQ+60Oi
         Ft7A==
X-Gm-Message-State: AB4q+uGs0fKuYO7BXwUQ/QANm+NjhE6grFIvvNJXWfwj791QDSl8y74M
	hryA9EQweBBJd+klHsEiRWCae6Xc2+QH+LSIl9BjcAgg9Ng+ABH5nSczLE69on4Qf43i7JaYRup
	D+mMTXbqoWrVpRz7/rSpLC8dxuPY/jYlJFd095NPXFpfhTpGtKZDrcNzf+ovngzNBIDVBxvEXiy
	l6
X-Gm-Gg: AZFdTZfaHr3/urbiafe+wMfoWUSYxouEWK5XK0N4MMWRToAH/mBG8eBcFOxi4Jo23Pe
	PiVBeEfn421inM+BXyZPy3CqoA3HKzoEtLO9EX8dd95XylqVvoaKfjaucj7BxFxqJTC2BbYfTfM
	Wt6XdZ3BAv1ONPBCM5tHdqja+n/SQS8xrWMXvoFpxTZiV564vIcjVdjZlBb57vWQGbPtzVJzh90
	i0Xsqj5c98DFM2J90rmF/uqJ3cklDEmPIq0SHX8xHEPuKqO6EX6ifksyb7cT1lrC64Oji4Lrcco
	DX8dbeYs6XtTEQN6EawDFtkNL+cPP3LyOPd7QiTYcD9KYUNq82ZCATh4uK8Z7CBqbWPI139M+GE
	mpcXWbWK6lLHSXxmu/IxJdZtLFRERF0/JZM9CRYjz1xEfHpSHjEo6MSUQ2EFPxEfbQZh2E9I29F
	hgE0mzeDAlNQ==
X-Received: by 2002:a05:7300:72cc:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38a57464b5bmr23268eec.4.1797372369689;
        Tue, 15 Dec 2026 14:06:09 -0800 (PST)
X-Received: by 2002:a05:7300:72cc:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38a57464b5bmr23222eec.4.1797372368993;
        Tue, 15 Dec 2026 14:06:08 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:08 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 2/8] python-linux-procfs: Remove the stale MANIFEST file
Date: Tue, 15 Dec 2026 17:05:58 -0500
Message-ID: <20261215220604.1322180-3-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-1-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com>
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

MANIFEST lists pflags-cmd.py, which doesn't exist, and leaves out
pflags, setup.py and pyproject.toml. setup.py also deletes it on
every run, so builds left " D MANIFEST" in git status.

Setuptools defaults already include the important files in the
sdist; if the Makefile and bitmasklist_test.py should ship there
too, a MANIFEST.in can be added instead.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 MANIFEST | 7 -------
 1 file changed, 7 deletions(-)
 delete mode 100644 MANIFEST

diff --git a/MANIFEST b/MANIFEST
deleted file mode 100644
index 20742ff..0000000
--- a/MANIFEST
+++ /dev/null
@@ -1,7 +0,0 @@
-MANIFEST
-COPYING
-Makefile
-pflags-cmd.py
-procfs/__init__.py
-procfs/procfs.py
-procfs/utilist.py
-- 
2.56.1

