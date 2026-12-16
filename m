Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444443;
	b=ZfVLDYmBQNtdOdpeMPU0GbQ6tlGlwDNmv2xFyFzn7uosmu2BfPEBWjBa1dYiECCoOWWY
	 pLaoErDL+7h5V/H81qNV0gQ9mlAb9d1NWyXMgRqWQ/jfRDycMYrA0gAGlMaDtV0Rsn9vP
	 VBVf58dSn/WMIj/Mgqlj4Hmax1rBdLy8XLT5AMOhcFeJvHq+HfQ5Bu51So1CLU+f+8lrq
	 M+z/iPoECe9dCJcHeaiL+puVU4swk5uFeEvBYH7AyrqfTRspyrTFKJcYqgOzo/M+Svcyr
	 7rSomiBjnGsNIFDddr+LhnGkXLNsHzbXsTY9xLXLT7WkFSaUABIBY+mjpmRp+DoeTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ndVZccppIQ71zL1HAZ8js2cWP7rqu/Ew8MJBJ8tb/eY=;
	b=ac1CgONQOX3LwwI15rvJHcbuaiZgn3g6qPj4da/IBAjBPms+i6po+ZlIcvsOm/mQZ0YC
	 y8A6lpa2xvlB6+glqnTVlTd0WxxsvJp0hCjYe1FmGqQI5tMaidjhpYRyYTxZ+AgTs3mmk
	 BDfXbGg9UEmx3AU5s76UswMF7BwcaFpg+5WZhKyFMj6FBBWQV+GrOGmCk7Xg2Jz2/SnIe
	 83goNr7ve3UdXm2aWsQ5cGWNr8RcGvc2InCDaenl4q2/r4JMA4pXuZtHm6l06ACMK6235
	 aHncepRSVXPQQ4MTqoXrkXUBDaM6evfiQr7uVQRC1w/kAx9+C9pL+IpWrltNfmR0q4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+JoTrPu;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8325606A33A
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8325606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+JoTrPu
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921e7e4b493so23379836d6.1
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444434; x=1798049234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ndVZccppIQ71zL1HAZ8js2cWP7rqu/Ew8MJBJ8tb/eY=;
        b=k+JoTrPu8o3T4dy/CdR578DM1xaDgvF8w5YcTQfZwYVt/TLglUXXZOPjp6p/RxD3S9
         bxCzYPhBqwQsZtPZa+fB9ASU7UW9iua6LghfT9PE2fifMJzfMyR8WV1b8JhxmugsKuli
         6hpFw/rIsqrzVrk/k1XuAzE/3o+AFciTKqek/SaHNE2Nciynh5KaQ3+ixXOog7xnpEDA
         onYXiQH7xA3SGOvuMf/iICSvsgd2Zggp/8bp60B30jcHSh3N0kwiPBFMcrdKIdXXwokQ
         UL0elj0MbI8dOPTjzT1pCPL+xbKv3QWoZe8+wUpeCLRkIfUPyJgOwxAZmLj6lbVRi+v/
         6pwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444434; x=1798049234;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndVZccppIQ71zL1HAZ8js2cWP7rqu/Ew8MJBJ8tb/eY=;
        b=iGk8mMjndeb3NKisn7m2cCD9aXXQ5+QVAtyYaScywDcwmApzJJto28XVjS8b9bz18S
         /Xz0st+W7fikJRNkN3Rfrm0V5ABk5rl1kdtaVVecMttLPtJcILP/FLQjbgQVo2PBccgu
         Qk2QxGlJzSZOmt4q/FM4IDAI6sxoywPgSE01MGFu9Qqx5z4TvKzkNMrVdF+0S2YSFfxA
         gQCNQdIWA1kXCQVrqOMf1JZK7fcTjawedNdKNCqXBmfAC4lDqEpi9QlmYVVTEOx7lAUa
         vg3J2XoiQ1EpAoFprDC/K6cvKpK4nEAnH3lY70VHGCOQy7d1NXZnK+l1ObBUsdNDhn0k
         W3tw==
X-Gm-Message-State: AB4q+uEX48sMFOeEvPn0PsCrsUEDzNRw9nXK83JK45zfpTh1vzhXl2nj
	sgL3EoUz/27jtf+JUY6rYCi/BoLvkSzd+af+owfEJcjY8zUi87Kzfh4DkFAt4A==
X-Gm-Gg: AZFdTZflmTaM5MvVl76yGIAEuOGpQ8I3k7neuTpedtWwWi53K/X+iKVuwfIY4NBwmf9
	qMYU9qo30YzCaC8XoG3xhf8pHze8+2HnVPRom1FRQ8bWL92uiPuAvl4SFHfR5mNf2W6pMWooM/G
	b+cWT3f3BxHx/8JcDl3l+kgWgPJYBV4hPo0UAwnvz2yJQnIpCI6F+1rt/E0ZaNLIkI8B6Mj7Hno
	9bTDSVos3GUKjxb4VopZboHj6Y0wlqikDULY7BEuhBCuhUokjEPOCnl+j5pGGC0fNfgl+Di3Ere
	6ms6MFrXQbQvdKLLDqhF3PPOZUzBeqIqlxqzSCiGyZey2tJJnl6yZKdSxaoatBUorcgNp/fsK4k
	U2oulqt7D7FPeVSsc8H3oWfylzIxhiILGVTNHmBYp0R0LQKZa1YLJiq+G5Jb2qVH6HwYEj3902V
	OpM2yfSzBA+UEk9avH80PXpEEl823I/NaqBqhPaIcq+9kpjviRI0unU0Np4RY3LcII32OwKxHiB
	QpMWpW7zSTSIGBxVGvpo34o1EYeczLmFHDfYQBVa9YAW4HHE3yHAi7gB2ZXWaiK/hyrV16IQeCs
	1i6SR5uj2ZwP1xRmyicbfHnL9NT1vRJ/dU1f8SoO2Wvp8NGbRV1qb97rMnYijVOKHzLzG031I80
	3N/fRFxxcNvA4ZtFeXPvggzkL
X-Received: by 2002:a05:6214:2dc6:b0:924:2a94:9302 with SMTP id 6a1803df08f44-92436803b48mr60375616d6.12.1797444433408;
        Wed, 16 Dec 2026 10:07:13 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:13 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 6/8] python-linux-procfs: Support the Python 3.9 baseline
Date: Wed, 16 Dec 2026 13:06:50 -0500
Message-ID: <20261216180652.68092-6-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-7-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-7-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:06:02 -0500, Luke Yang wrote:
> python-linux-procfs: Support the Python 3.9 baseline

Signed-off-by: John Kacur <jkacur@redhat.com>
