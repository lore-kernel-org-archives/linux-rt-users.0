Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798096842;
	b=tVX/qvsFqdYBwMZd/r4eg/dXsJkhItRQXITpxDibu2TfNyA1Us1XpGcauvL6n7ZtKQLZ
	 HA/Ot0qY88jRH6D1URxgBopVjHOuOygLPHMtAtr4FQlIviZOup+8gu6iko3TX24KxIZUc
	 m88SmInyHnEMV82vc1DpFbi2z/E5OlNmATbuq/MLiPmBkzcpopjCWXWGO5nS62whQYBMG
	 5P/Ccmu+1fCZPNaNytx3nXpxF2bS3lgaOGw+RwQ+sAqz6GOHDIdLEd5oGEw5irdnGTjMI
	 pm5CsegqD/o4PHuyg4poevzGx177f6JuF3Og/PbbMNWrxqg1BPtyLdwUpyHmcErEWEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
	b=Qt8em2jlkLQ+ygaLWM8GICIkxcHXuI465Ez5uo6bqpVM8h3ctXFoQ/LbnTGzdnOFGBeP
	 sKlkkGeL6Sqh9OKLB5ds2b5oTJ++HaYI1OvxpBqbtDxSTvfe4BHsmJTj3TP4K7lCO9L9k
	 GsXluJfWuW+3I6B9k5yfhkaIOJCNOPHlkm711616ixxmFZU4am+jLTOaMllp9rhK7y5uX
	 HhfGbrf6j7cMKgRTAm2n3/e8k5Sv7qK9zYlMHw697JMp9XIH3hIhtKUzy1mp37q9p8TuM
	 O7ckGDEkhxm24auAuD2QTXDBWu4TKP2Ucwgna2KrBAJ0vVlDN9qqXOWkbWC4+jobnYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRdWMgu8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF24606A324
	for <linux-rt-users@vger.kernel.org>; Thu, 24 Dec 2026 07:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF24606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRdWMgu8
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so632455a91.0
        for <linux-rt-users@vger.kernel.org>; Wed, 23 Dec 2026 23:20:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096841; cv=none;
        d=google.com; s=arc-20260327;
        b=ElMzzv/5u17X+XWkJV56pWLY4Tu2iqLfOR9SyjQb8/CpLknW4bZ9BY8TfZHbVxcOP/
         8WBTq7zybp1ZgktEA4q61jJB8OXUY+RWxYk5xZta9ryyST5Zut91iIMSsSVq1t053owT
         1k1Q3el7MeWtzGRNicmzTD+TQSrir+gFIbuecreaGsHm38qTexTVBmNxnqBNP2g0TBWn
         fYP7eENgIJL+rfjLc+nFy/baxmim5etSmPzywbG1Q4ZkRnWPMyue/U4oT9wAt1QP0WJz
         tZW4Z2DBuWxoW7nJ5nLBU3sfM3Hj6EMZqPy+mO13s90Bzl6aUdfgO9rdu4i1DTkRrvfY
         XYdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        fh=BBGxfVsORe9YW/RCuwNZQWedTDduonwFKnrYsfAukLk=;
        b=l/zLw3JQauMi1mV59ZzrAaNgok2i/fKaMRoxUBvgyuLKPBHpRTM6pfgz6W1GaQaSnk
         IdkX2haCegWSJzrXqGKTxW4Cepz3x5maX+dXw0u2i3EyIyxGa9tWKysYndTEbfspxDnn
         XSSBc1B2GPwSzWbjSTXjG1UR2obhOxVZ0kVtppK6C2F7b6pYecx9ZTFhjrcF0P39C6QN
         8RLMHmx/zttNLGwiOjPLqxOB+59Ebl7hXydMMF7Oj9unSqJHs4XLoni0RZNwxH5EioXD
         2j+Hc9RJUI2CVqKgqJ6g176VUpkxUSQirsu2EMJYuVQp3da4s4eNQ5wFutUDMNOpEJCm
         kuUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096841; x=1798701641; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        b=qRdWMgu8Tv2PhuzPl8KKOmnhrZZXoK9XFxVtm1wG9R6qRJkYgcRybwlhz4ySwsHixo
         la7FB1mtSsOoLhwOuI/M2J6hhTwv8rtxe1LGkjVXn/FkDwnABA8DkLALUXgIslDH7e1a
         QwAo1Jv49/SnMu5igqR5TDmjtbUbGrSUg6fhEscBShskPJ5DJkFnPoaeG/Tyzc1VBC3I
         aO6Ot96/I7vpIecee2t6uS+/zIvg9GfVEk8zLGYMMcBso+R65xlnFCCmYXlZ0hAQ+VRK
         ufTEyV/ZaMOm5uoyKqEjtvretBZyOQXZkBUlWQr1JlxqbJ3DNVZV/ATdnSMCcxNVPDXo
         iAng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096841; x=1798701641;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        b=nHNTbz3y/E/zatobsLm7Jf+WvBwSPCbEi1Ap8IeEgbmlqf5uX90jOcHPpXnIUlwkUT
         //AAQojJ0p5tTxwbVharKvw5N2bkJtmW//0H7eZvRIW0VKlbk2QfssrZ5ziARy5m+00D
         1srmw2cCIHKNr1JJjkUyNKHxEYi6OZiOA+/CtElU67b7ly2kncOi0HLzhhqqlzvG+Hh8
         y2s4JQKUZmKm13tqZx+0q660X7C2SguiqJuTguG5L61IZxGcjVpa6jk+P/nm4s6WwY4W
         27VxluvhLf2qHiB9VHeKCHSamYiuixVjSJyTAsnu4OgZG89hPgeEAl8cjwi4CdEovveX
         NTnA==
X-Forwarded-Encrypted: i=1; AL+hErG/9ka7/VgPF5DIXWcqrD2RjDZ9BQvvwv0FxzXyp8JSrU4wlUo68zf6545F/M4BTM2zRXS64o3IB4IVNsxgHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGC1Y8SqVVizDinpWX2kAo57yIwF8gb9hgu6M/1YP2fcMdbvh7v
	6a6yabMMfVgDvVNl645gezbD32/Y9EhR95Zo14D4navS4NF1urirQ+pBy2VxAV2+FYsFBu9Y+Jf
	ya/PcZG3hTPpJU98Nd9N///rVkKM1xA==
X-Gm-Gg: AZFdTZf9QI1C9IvZluRlbxtNhJSQigfQq5oCWHD3zfFoyn2h/kT4EBNrui8VyThiYaE
	b0rJyYUC2ibMAnXHtJlLhEbeuxxv6hGhaxvNMBrcxUuXKFAwka5s0eB01U7udIzwkISG1c2zHlI
	fbdhFUwSoXwsTzXuPv1v39kKWwoc4HbxvbzaLna8Hin6lVknYHsEgeY/GZ8a1tllWLrnY/zZYhw
	nDIB4Dgr7fhMvHmjtGiez37app0mc9/RSKTfbWEerWhpNtOYvUMmFIFta3h8hbAu7RAvyDTJJny
	rDQqtTdKt4CnC2qHBvEFiBd4Bewp04GtkmhjhikBvuCr9wJszDSyIYoeq4uEy6cVwFc6YlpKqoR
	VWHEU7HcxlU4BwSNH8j+AlsHR5qOB39Dp6r5Ux4ST1o2iS9ACJE6Iz1QS0iftYalwDIxWo+EkVD
	Vh2qiaR7nsaB1UgW8=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3bbbb7dc4e1mr7959462a91.49.1798096841569; Wed, 23 Dec 2026
 23:20:41 -0800 (PST)
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?7KGw7KSA7Z2s?= <amuro.june@gmail.com>
Date: Thu, 24 Dec 2026 16:20:30 +0900
X-Gm-Features: Aa3M54owwotWDoZF7J6RuvAotbnb-2Ww_vcYL4favnN-MeXEekMJIJ2poynVXcc
Message-ID: <CAGxXo9p99VDdFSBCk4iHC6g+vRAJ5msZu1zy9LSfQ9Vi2rZo5A@mail.gmail.com>
Subject: eventpoll: ~69% stress-epoll throughput drop on arm64 PREEMPT_RT
 after 0c43094f8cc9
To: "namcao@linutronix.de" <namcao@linutronix.de>
Cc: "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>, 
	"linux-rt-users@vger.kernel.org" <linux-rt-users@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Nam,

We backported commit 0c43094f8cc9 ("eventpoll: Replace rwlock with
spinlock") to a vendor 6.6.65-rt47 kernel (PREEMPT_RT, arm64,
8x Cortex-A78C). It fixes a real problem for us: stalls caused by a
circular wait between ep->lock readers, a blocked writer and CFS
bandwidth throttling. They no longer reproduce with the patch.

However, stress-epoll shows a larger drop than the commit message
reports (-30% to -47% on 12 x86 CPUs, -4% to -11% on 4 riscv CPUs):

  threads   before    after    diff
        8     5338     1657    -69%
       16     5888     1708    -71%
       32     6110     1722    -72%
       64     5997     1668    -72%
      128     6018     1667    -72%
  (events/ms, average of 3 runs)

Both are debug builds, but the patched kernel is similarly slow
without the debug options (1753-1903 events/ms).

During the test only about 2 of the 8 CPUs are busy, and most producer
threads are in D state in ep_poll_callback(). So it looks like they
now mostly sleep on the rt_mutex-based ep->lock, while they used to
enter concurrently as readers. We have not tested mainline or a
!PREEMPT_RT kernel, so we cannot confirm that PREEMPT_RT is the cause.

We understand that this is a worst-case microbenchmark, and we are not
asking for a revert.

1. Were the numbers in the commit message measured with PREEMPT_RT? If
   not, is a drop of this size expected there?

2. Are there any plans or ideas to reduce ep->lock contention on
   PREEMPT_RT without bringing back the priority inversion?
   We tried commit 8fab552f0185 ("eventpoll: check the event mask
   before taking ep->lock"), but it did not help in our test.

We are happy to test patches or share more data.

Thanks,
Junhee
